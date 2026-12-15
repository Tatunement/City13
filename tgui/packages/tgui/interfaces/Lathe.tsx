import { useBackend } from '../backend';
import { Window } from '../layouts';
import { capitalize } from 'common/string';
import { Material } from './Fabrication/Types';
import { Button, Section, LabeledList, ProgressBar } from '../components';

type LatheData = {
  materials: Material[];
  selected_item_name: string;
  cost: string;
  materialtotal: number;
  materialsmax: number;
}

export const Lathe = (props, context) => {
  const { act, data } = useBackend<LatheData>(context);
  const { selected_item_name, cost, materials, materialtotal, materialsmax } = data;
  const filteredMaterials = materials.filter((material) => material.amount > 0);

  return (
  <Window theme="hackerman">
    <LabeledList>
      <LabeledList.Item>
        <h1 style={{ textAlign: 'center' }}> Lathe Menu </h1>
        <Section width={20} height={15}>
          <LabeledList>
            <LabeledList.Item label={selected_item_name}>
              <label> Cost: {cost + ' cm³'} </label>
            </LabeledList.Item>
            <LabeledList.Item label="Other Recipes">
              <Button
                onClick={() => act('next')}>
                <label> Next </label>
              </Button>
            </LabeledList.Item>
          </LabeledList>
        </Section>
        <Button
          onClick={() => act('start_lathe')}
        >
          <label> Start Lathe </label>
        </Button>
      </LabeledList.Item>
    </LabeledList>
    <Section title="Total Materials">
      <LabeledList>
          {filteredMaterials.map((material) => (
            <LabeledList.Item
              key={material.name}
              label={capitalize(material.name)}>
              <ProgressBar
                style={{
                  transform: 'scaleX(-1) scaleY(1)',
                }}
                value={materialsmax - material.amount}
                maxValue={materialsmax}
                backgroundColor={material.color}
                color="black">
                <div style={{ transform: 'scaleX(-1)' }}>
                  {material.amount + ' cm³'}
                </div>
              </ProgressBar>
            </LabeledList.Item>
          ))}
      </LabeledList>
    </Section>
  </Window>);
};
