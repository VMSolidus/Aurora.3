import {
  Box,
  LabeledList,
  ProgressBar,
  Section,
  Stack,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { useBackend } from '../backend';
import { Window } from '../layouts';

type CritSlot = {
  slot: number;
  label: string;
  kind:
    | 'free'
    | 'pilot'
    | 'destroyed'
    | 'weapon'
    | 'ammo'
    | 'reactor'
    | 'component';
};

type MechLocation = {
  id: string;
  name: string;
  armor: number;
  max_armor: number;
  structure: number;
  max_structure: number;
  destroyed: BooleanLike;
  crit_slots: CritSlot[];
};

type MechWeapon = {
  hardpoint: string;
  name: string;
  active: BooleanLike;
};

type MechAmmoBin = {
  name: string;
  ammo_type: string;
  location: string;
  rounds: number;
  max_rounds: number;
  case_protected: BooleanLike;
  cooked_off: BooleanLike;
};

type MechReactor = {
  name: string;
  charge: number;
  max_charge: number;
  fuel_label: string;
  fuel_value: string;
  warning: string;
};

type MechPaperDollData = {
  mech_name: string;
  power_on: BooleanLike;
  deflection_chance: number;
  tonnage: number;
  engine_rating: number;
  heat: number;
  max_heat: number;
  heat_dissipation: number;
  heat_sink_count: number;
  locations: Record<string, MechLocation>;
  weapons: MechWeapon[];
  ammo_bins: MechAmmoBin[];
  reactor: MechReactor | null;
};

const CRIT_KIND_COLORS: Record<CritSlot['kind'], string> = {
  free: '#2e3842',
  destroyed: '#1b1f24',
  pilot: '#c97a16',
  reactor: '#b52b27',
  ammo: '#a66314',
  weapon: '#2b6cb0',
  component: '#2f855a',
};

const getBarColor = (current: number, max: number) => {
  if (max <= 0 || current <= 0) return 'bad';
  const ratio = current / max;
  if (ratio > 0.6) return 'good';
  if (ratio > 0.25) return 'average';
  return 'bad';
};

const getSilhouetteColor = (
  current: number,
  max: number,
  mode: 'armor' | 'structure',
  destroyed?: BooleanLike,
) => {
  if (destroyed || max <= 0 || current <= 0) {
    return '#2a1a1a';
  }
  const ratio = current / max;
  if (mode === 'armor') {
    if (ratio >= 0.99) return '#00b5ad';
    if (ratio > 0.6) return '#21ba45';
    if (ratio > 0.25) return '#fbbd08';
    return '#db2828';
  }
  if (ratio >= 0.99) return '#21ba45';
  if (ratio > 0.6) return '#a3c933';
  if (ratio > 0.25) return '#f2711c';
  return '#db2828';
};

const getStrokeColor = (
  current: number,
  max: number,
  destroyed?: BooleanLike,
) => {
  if (destroyed || max <= 0 || current <= 0) return '#db2828';
  return '#0f1419';
};

const PipStrip = ({
  x,
  y,
  current,
  max,
  color,
  count = 6,
}: {
  x: number;
  y: number;
  current: number;
  max: number;
  color: string;
  count?: number;
}) => {
  const filled = max > 0 ? Math.ceil((current / max) * count) : 0;
  const pipWidth = 5;
  const gap = 2;
  const startX = x - ((count * (pipWidth + gap) - gap) / 2);
  return (
    <g>
      {Array.from({ length: count }, (_, i) => (
        <rect
          key={i}
          x={startX + i * (pipWidth + gap)}
          y={y}
          width={pipWidth}
          height={4}
          rx={1}
          fill={i < filled ? color : '#1b222a'}
          stroke="#0b0f14"
          strokeWidth={0.6}
        />
      ))}
    </g>
  );
};

const MechSilhouette = ({
  locs,
  mode,
}: {
  locs: Record<string, MechLocation>;
  mode: 'armor' | 'structure';
}) => {
  const getVal = (loc?: MechLocation) =>
    loc ? (mode === 'armor' ? loc.armor : loc.structure) : 0;
  const getMax = (loc?: MechLocation) =>
    loc ? (mode === 'armor' ? loc.max_armor : loc.max_structure) : 1;

  const head = locs.head;
  const torso = locs.torso;
  const lArm = locs.left_arm;
  const rArm = locs.right_arm;
  const lLeg = locs.left_leg;
  const rLeg = locs.right_leg;

  const partProps = (loc?: MechLocation) => {
    const val = getVal(loc);
    const max = getMax(loc);
    return {
      fill: getSilhouetteColor(val, max, mode, loc?.destroyed),
      stroke: getStrokeColor(val, max, loc?.destroyed),
      strokeWidth: loc?.destroyed || val <= 0 ? 1.8 : 1.5,
      strokeDasharray: loc?.destroyed || val <= 0 ? '3,2' : undefined,
      val,
      max,
    };
  };

  const pHead = partProps(head);
  const pTorso = partProps(torso);
  const pLArm = partProps(lArm);
  const pRArm = partProps(rArm);
  const pLLeg = partProps(lLeg);
  const pRLeg = partProps(rLeg);

  return (
    <Box textAlign="center">
      <svg
        viewBox="0 0 240 220"
        width="240"
        height="220"
        style={{ display: 'block', margin: '0 auto' }}
      >
        {/* Head / Ripley Canopy */}
        <polygon
          points="100,12 140,12 148,30 142,46 98,46 92,30"
          fill={pHead.fill}
          stroke={pHead.stroke}
          strokeWidth={pHead.strokeWidth}
          strokeDasharray={pHead.strokeDasharray}
        />
        <rect
          x="105"
          y="20"
          width="30"
          height="10"
          rx="2"
          fill="#0d151e"
          opacity="0.7"
        />

        {/* Torso / Main Chassis */}
        <polygon
          points="80,48 160,48 168,72 156,126 84,126 72,72"
          fill={pTorso.fill}
          stroke={pTorso.stroke}
          strokeWidth={pTorso.strokeWidth}
          strokeDasharray={pTorso.strokeDasharray}
        />
        <rect
          x="106"
          y="64"
          width="28"
          height="24"
          rx="3"
          fill="#0d151e"
          opacity="0.5"
        />

        {/* Left Arm + Power Claw */}
        <polygon
          points="52,52 74,52 72,96 64,122 44,122 46,84"
          fill={pLArm.fill}
          stroke={pLArm.stroke}
          strokeWidth={pLArm.strokeWidth}
          strokeDasharray={pLArm.strokeDasharray}
        />
        <polygon
          points="42,122 64,122 68,142 58,146 54,132 48,132 44,146 36,142"
          fill={pLArm.fill}
          stroke={pLArm.stroke}
          strokeWidth={pLArm.strokeWidth}
        />

        {/* Right Arm + Power Claw */}
        <polygon
          points="166,52 188,52 194,84 196,122 176,122 168,96"
          fill={pRArm.fill}
          stroke={pRArm.stroke}
          strokeWidth={pRArm.strokeWidth}
          strokeDasharray={pRArm.strokeDasharray}
        />
        <polygon
          points="176,122 198,122 204,142 196,146 192,132 186,132 182,146 172,142"
          fill={pRArm.fill}
          stroke={pRArm.stroke}
          strokeWidth={pRArm.strokeWidth}
        />

        {/* Left Leg + Stompy Foot */}
        <polygon
          points="84,128 112,128 108,192 78,192"
          fill={pLLeg.fill}
          stroke={pLLeg.stroke}
          strokeWidth={pLLeg.strokeWidth}
          strokeDasharray={pLLeg.strokeDasharray}
        />
        <polygon
          points="72,192 112,192 116,208 66,208"
          fill={pLLeg.fill}
          stroke={pLLeg.stroke}
          strokeWidth={pLLeg.strokeWidth}
        />

        {/* Right Leg + Stompy Foot */}
        <polygon
          points="128,128 156,128 162,192 132,192"
          fill={pRLeg.fill}
          stroke={pRLeg.stroke}
          strokeWidth={pRLeg.strokeWidth}
          strokeDasharray={pRLeg.strokeDasharray}
        />
        <polygon
          points="128,192 168,192 174,208 124,208"
          fill={pRLeg.fill}
          stroke={pRLeg.stroke}
          strokeWidth={pRLeg.strokeWidth}
        />

        {/* Numeric Labels + Pip Strips */}
        <text x="120" y="39" fontSize="9" fontWeight="bold" fill="#fff" textAnchor="middle">
          {pHead.val}
        </text>
        <PipStrip x={120} y={41} current={pHead.val} max={pHead.max} color="#fff" count={5} />

        <text x="120" y="102" fontSize="10" fontWeight="bold" fill="#fff" textAnchor="middle">
          {pTorso.val}
        </text>
        <PipStrip x={120} y={107} current={pTorso.val} max={pTorso.max} color="#fff" count={7} />

        <text x="56" y="88" fontSize="9" fontWeight="bold" fill="#fff" textAnchor="middle">
          {pLArm.val}
        </text>
        <PipStrip x={56} y={93} current={pLArm.val} max={pLArm.max} color="#fff" count={5} />

        <text x="184" y="88" fontSize="9" fontWeight="bold" fill="#fff" textAnchor="middle">
          {pRArm.val}
        </text>
        <PipStrip x={184} y={93} current={pRArm.val} max={pRArm.max} color="#fff" count={5} />

        <text x="95" y="164" fontSize="9" fontWeight="bold" fill="#fff" textAnchor="middle">
          {pLLeg.val}
        </text>
        <PipStrip x={95} y={169} current={pLLeg.val} max={pLLeg.max} color="#fff" count={5} />

        <text x="145" y="164" fontSize="9" fontWeight="bold" fill="#fff" textAnchor="middle">
          {pRLeg.val}
        </text>
        <PipStrip x={145} y={169} current={pRLeg.val} max={pRLeg.max} color="#fff" count={5} />
      </svg>
    </Box>
  );
};

const LocationCard = ({ loc }: { loc?: MechLocation }) => {
  if (!loc) {
    return (
      <Section title="Missing">
        <Box color="bad">No data</Box>
      </Section>
    );
  }

  return (
    <Section
      title={loc.name.toUpperCase()}
      buttons={
        loc.destroyed ? (
          <Box color="bad" bold>
            DESTROYED
          </Box>
        ) : null
      }
    >
      <LabeledList>
        <LabeledList.Item label="Armor">
          <ProgressBar
            value={loc.armor}
            maxValue={Math.max(1, loc.max_armor)}
            color={loc.armor > 0 ? 'teal' : 'bad'}
          >
            {loc.armor} / {loc.max_armor}
          </ProgressBar>
        </LabeledList.Item>
        <LabeledList.Item label="Struct">
          <ProgressBar
            value={loc.structure}
            maxValue={Math.max(1, loc.max_structure)}
            color={getBarColor(loc.structure, loc.max_structure)}
          >
            {loc.structure} / {loc.max_structure}
          </ProgressBar>
        </LabeledList.Item>
      </LabeledList>
      <Box mt={1}>
        <Box fontSize="0.85em" color="label" mb={0.5}>
          Critical Slots (12)
        </Box>
        <Stack wrap="wrap" g={0.5}>
          {loc.crit_slots.map((slot) => (
            <Stack.Item key={slot.slot} basis="48%">
              <Box
                px={0.6}
                py={0.2}
                fontSize="0.8em"
                backgroundColor={CRIT_KIND_COLORS[slot.kind]}
                color={slot.kind === 'destroyed' ? '#666' : '#fff'}
                style={{
                  borderRadius: '2px',
                  whiteSpace: 'nowrap',
                  overflow: 'hidden',
                  textOverflow: 'ellipsis',
                }}
              >
                {slot.slot}. {slot.label}
              </Box>
            </Stack.Item>
          ))}
        </Stack>
      </Box>
    </Section>
  );
};

export const MechPaperDoll = () => {
  const { data } = useBackend<MechPaperDollData>();
  const locs = data.locations || {};

  return (
    <Window width={860} height={720}>
      <Window.Content scrollable>
        <Section
          title={`${data.mech_name} — Technical Diagnostics Readout`}
          buttons={
            <Stack g={1}>
              <Stack.Item>
                <Box color={data.power_on ? 'good' : 'bad'} bold>
                  {data.power_on ? 'ONLINE' : 'OFFLINE'}
                </Box>
              </Stack.Item>
              <Stack.Item>
                <Box color="teal" bold>
                  Deflection: {data.deflection_chance}%
                </Box>
              </Stack.Item>
              <Stack.Item>
                <Box color="label" bold>
                  {data.tonnage}t | Rating {data.engine_rating}
                </Box>
              </Stack.Item>
            </Stack>
          }
        >
          <Stack g={1} mb={1}>
            <Stack.Item basis="50%">
              <Section title="External Armor Pips">
                <MechSilhouette locs={locs} mode="armor" />
              </Section>
            </Stack.Item>
            <Stack.Item basis="50%">
              <Section title="Internal Structure Pips">
                <MechSilhouette locs={locs} mode="structure" />
              </Section>
            </Stack.Item>
          </Stack>

          <Stack g={1} mb={1}>
            <Stack.Item grow />
            <Stack.Item basis="32%">
              <LocationCard loc={locs.head} />
            </Stack.Item>
            <Stack.Item grow />
          </Stack>

          <Stack g={1} mb={1}>
            <Stack.Item basis="32%">
              <LocationCard loc={locs.left_arm} />
            </Stack.Item>
            <Stack.Item basis="36%">
              <LocationCard loc={locs.torso} />
            </Stack.Item>
            <Stack.Item basis="32%">
              <LocationCard loc={locs.right_arm} />
            </Stack.Item>
          </Stack>

          <Stack g={1}>
            <Stack.Item grow />
            <Stack.Item basis="34%">
              <LocationCard loc={locs.left_leg} />
            </Stack.Item>
            <Stack.Item basis="34%">
              <LocationCard loc={locs.right_leg} />
            </Stack.Item>
            <Stack.Item grow />
          </Stack>
        </Section>

        <Stack g={1}>
          <Stack.Item basis="34%">
            <Section title="Reactor">
              {data.reactor ? (
                <LabeledList>
                  <LabeledList.Item label="Core">
                    {data.reactor.name}
                  </LabeledList.Item>
                  <LabeledList.Item label="Heat">
                    <ProgressBar
                      value={data.heat}
                      maxValue={Math.max(1, data.max_heat)}
                      color={
                        data.heat >= 85
                          ? 'bad'
                          : data.heat >= 60
                            ? 'average'
                            : 'teal'
                      }
                    >
                      {data.heat} / {data.max_heat} (-{data.heat_dissipation}/t,{' '}
                      {data.heat_sink_count} sinks)
                    </ProgressBar>
                  </LabeledList.Item>
                  <LabeledList.Item label="Charge">
                    <ProgressBar
                      value={data.reactor.charge}
                      maxValue={Math.max(1, data.reactor.max_charge)}
                      color={getBarColor(
                        data.reactor.charge,
                        data.reactor.max_charge,
                      )}
                    >
                      {Math.round(data.reactor.charge)} /{' '}
                      {data.reactor.max_charge}
                    </ProgressBar>
                  </LabeledList.Item>
                  {data.reactor.fuel_label ? (
                    <LabeledList.Item label={data.reactor.fuel_label}>
                      {data.reactor.fuel_value}
                    </LabeledList.Item>
                  ) : null}
                  {data.reactor.warning ? (
                    <LabeledList.Item label="Alert">
                      <Box color="bad" bold>
                        {data.reactor.warning}
                      </Box>
                    </LabeledList.Item>
                  ) : null}
                </LabeledList>
              ) : (
                <Box color="bad">NO REACTOR INSTALLED</Box>
              )}
            </Section>
          </Stack.Item>

          <Stack.Item basis="33%">
            <Section title="Weapons & Hardpoints">
              {data.weapons?.length ? (
                <LabeledList>
                  {data.weapons.map((w) => (
                    <LabeledList.Item key={w.hardpoint} label={w.hardpoint}>
                      <Box color={w.active ? 'good' : 'default'}>
                        {w.name}
                        {w.active ? ' [ACTIVE]' : ''}
                      </Box>
                    </LabeledList.Item>
                  ))}
                </LabeledList>
              ) : (
                <Box color="average">No hardpoint equipment mounted.</Box>
              )}
            </Section>
          </Stack.Item>

          <Stack.Item basis="33%">
            <Section title="Shot Lockers & Ammo">
              {data.ammo_bins?.length ? (
                <Stack vertical g={0.75}>
                  {data.ammo_bins.map((bin, idx) => (
                    <Stack.Item key={`${bin.name}-${idx}`}>
                      <Box bold mb={0.25}>
                        {bin.name}{' '}
                        {bin.location ? (
                          <Box as="span" color="label">
                            [{bin.location.toUpperCase()}]
                          </Box>
                        ) : null}{' '}
                        {bin.case_protected ? (
                          <Box as="span" color="teal">
                            [CASE]
                          </Box>
                        ) : null}
                        {bin.cooked_off ? (
                          <Box as="span" color="bad">
                            [COOKED OFF]
                          </Box>
                        ) : null}
                      </Box>
                      <ProgressBar
                        value={bin.rounds}
                        maxValue={Math.max(1, bin.max_rounds)}
                        color={getBarColor(bin.rounds, bin.max_rounds)}
                      >
                        {bin.rounds} / {bin.max_rounds}
                      </ProgressBar>
                    </Stack.Item>
                  ))}
                </Stack>
              ) : (
                <Box color="average">No ammo bins loaded.</Box>
              )}
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
