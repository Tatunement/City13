import { useBackend } from '../backend';
import { Button, Section } from '../components';
import { Window } from '../layouts';

export const CombineCommunications = (props, context) => {
  const { act, data } = useBackend(context);
  return(
  <Window width={300} height={300}>
    <Section theme="combine">
      <h1> CALL EXIT TRAIN</h1>

      <Button onClick={() => act('callShuttle')}>Call Train</Button>

    </Section>
  </Window>);
};
