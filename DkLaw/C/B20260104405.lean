import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230128429
import DkLaw.D.A20240103129
import DkLaw.D.A20250064929

namespace DkLaw.C.B20260104405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 21, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230128429_0 : List ExtParaRef := [⟨"§ 2", "A20230128429", "11", 0⟩]
def expectedExtFaults_A20230128429_0 : List ParaFault := []
theorem ext_verified_A20230128429_0 : checkExtParaRefsTo DkLaw.D.A20230128429.law extRefs_A20230128429_0 = expectedExtFaults_A20230128429_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240103129", "43 b", 1⟩, ⟨"§ 3, stk. 1", "A20240103129", "43 c", 1⟩, ⟨"§ 3, stk. 1", "A20240103129", "43 d", 1⟩, ⟨"§ 3, stk. 1", "A20240103129", "43 i", 1⟩, ⟨"§ 3, stk. 1", "A20240103129", "43 i", 6⟩, ⟨"§ 3, stk. 3", "A20240103129", "43 i", 6⟩, ⟨"§ 4", "A20240103129", "50 a", 5⟩, ⟨"§ 6, stk. 1", "A20240103129", "43 i", 1⟩, ⟨"§ 6, stk. 1", "A20240103129", "43 b", 0⟩, ⟨"§ 6, stk. 1", "A20240103129", "43 d", 0⟩, ⟨"§ 6, stk. 1", "A20240103129", "43 b", 1⟩, ⟨"§ 6, stk. 1", "A20240103129", "43 c", 1⟩, ⟨"§ 6, stk. 1", "A20240103129", "43 d", 1⟩, ⟨"§ 6, stk. 2", "A20240103129", "43 b", 1⟩, ⟨"§ 6, stk. 2", "A20240103129", "43 c", 1⟩, ⟨"§ 6, stk. 2", "A20240103129", "43 d", 1⟩, ⟨"§ 6, stk. 2", "A20240103129", "43 b", 0⟩, ⟨"§ 6, stk. 2", "A20240103129", "50 a", 5⟩, ⟨"§ 7", "A20240103129", "43 i", 1⟩, ⟨"§ 7", "A20240103129", "43 i", 2⟩, ⟨"§ 7", "A20240103129", "43 i", 3⟩, ⟨"§ 7", "A20240103129", "43 i", 4⟩, ⟨"§ 7", "A20240103129", "43 i", 5⟩, ⟨"§ 8, stk. 1", "A20240103129", "43 i", 2⟩, ⟨"§ 8, stk. 1", "A20240103129", "43 i", 3⟩, ⟨"§ 8, stk. 1", "A20240103129", "43 i", 4⟩, ⟨"§ 9, stk. 1", "A20240103129", "43 b", 1⟩, ⟨"§ 9, stk. 1", "A20240103129", "43 c", 1⟩, ⟨"§ 9, stk. 1", "A20240103129", "43 d", 1⟩, ⟨"§ 9, stk. 1", "A20240103129", "43 i", 1⟩, ⟨"§ 10, stk. 1", "A20240103129", "43 b", 0⟩, ⟨"§ 10, stk. 1", "A20240103129", "43 d", 0⟩, ⟨"§ 14, stk. 1", "A20240103129", "43 b", 0⟩, ⟨"§ 14, stk. 1", "A20240103129", "43 d", 0⟩, ⟨"§ 14, stk. 2", "A20240103129", "43 b", 0⟩, ⟨"§ 14, stk. 2", "A20240103129", "43 d", 0⟩, ⟨"§ 15, stk. 2", "A20240103129", "43 b", 4⟩, ⟨"§ 19", "A20240103129", "43 b", 0⟩, ⟨"§ 19", "A20240103129", "43 d", 0⟩, ⟨"§ 20, stk. 1", "A20240103129", "43 j", 1⟩, ⟨"§ 20, stk. 2", "A20240103129", "43 c", 1⟩, ⟨"§ 20, stk. 2", "A20240103129", "43 d", 1⟩, ⟨"§ 20, stk. 3", "A20240103129", "43 c", 1⟩, ⟨"§ 20, stk. 3", "A20240103129", "43 d", 1⟩, ⟨"§ 20, stk. 8", "A20240103129", "50 a", 5⟩, ⟨"§ 22, stk. 3", "A20240103129", "43 b", 0⟩, ⟨"§ 22, stk. 3", "A20240103129", "43 d", 0⟩, ⟨"§ 26, stk. 1", "A20240103129", "66", 1⟩, ⟨"§ 26, stk. 2", "A20240103129", "66", 3⟩, ⟨"§ 28, stk. 7", "A20240103129", "43 b", 0⟩, ⟨"§ 28, stk. 7", "A20240103129", "43 d", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "50 a", 6⟩, ⟨"Indledning (hjemmel)", "A20240103129", "50 a", 7⟩, ⟨"Indledning (hjemmel)", "A20240103129", "50 a", 8⟩, ⟨"Indledning (hjemmel)", "A20240103129", "55", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 d", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "58 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "58 b", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 2", "A20250064929", "10", 0⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

end DkLaw.C.B20260104405
