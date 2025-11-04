import { StatusBar } from 'expo-status-bar';
import { StyleSheet, Text, View } from 'react-native';
import { AppScreen } from './src/layout/App';

// context providers
import { UniversalProvider } from './src/shared/context/UniversalProvider';

export default function App() {
  return (
    <View style={styles.container}>
      <UniversalProvider>
          <AppScreen />
      </UniversalProvider>
      {/* <StatusBar style="auto" /> */}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#fff',
    alignItems: 'center',
    justifyContent: 'center',
  },
});
