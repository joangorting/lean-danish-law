import DkLaw.Basic
import DkLaw.D.A20100153130
import DkLaw.D.A20120010129

namespace DkLaw.C.B20250181705
open DkLaw

def extRefs_A20100153130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20100153130", "1", 1⟩, ⟨"§ 1, stk. 1", "A20100153130", "1", 2⟩, ⟨"§ 1, stk. 1", "A20100153130", "1", 3⟩, ⟨"§ 1, stk. 1", "A20100153130", "1", 4⟩, ⟨"§ 1, stk. 1", "A20100153130", "1", 5⟩, ⟨"§ 1, stk. 3", "A20100153130", "8", 2⟩, ⟨"§ 14, stk. 4", "A20100153130", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20100153130", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20100153130", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20100153130", "14", 3⟩]
def expectedExtFaults_A20100153130_0 : List ParaFault := []
theorem ext_verified_A20100153130_0 : checkExtParaRefsTo DkLaw.D.A20100153130.law extRefs_A20100153130_0 = expectedExtFaults_A20100153130_0 := by decide +kernel

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.B20250181705
