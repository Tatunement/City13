import { useBackend } from '../backend';
import { Button, Section } from '../components';
import { Window } from '../layouts';

export const ScrapRedemption = (props, context) => {
  const { act, data } = useBackend(context);
  const credits = data.credits;
  return(
  <Window theme="combine" width={300} height={300}>
    <Section>
      <h1> RATION CREDITS: {credits}</h1>

      <Button onClick={() => act('giveration')}>Collect Ration Credits</Button>

    </Section>
  </Window>);
};
