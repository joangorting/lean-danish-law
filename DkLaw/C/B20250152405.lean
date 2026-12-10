import DkLaw.Basic
import DkLaw.D.A20230040730
import DkLaw.D.B20230069505

namespace DkLaw.C.B20250152405
open DkLaw

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20230040730", "8", 0⟩, ⟨"§ 12, stk. 1", "A20230040730", "15", 1⟩, ⟨"§ 12, stk. 1", "A20230040730", "15", 2⟩, ⟨"§ 12, stk. 1", "A20230040730", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_B20230069505_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "B20230069505", "2", 1⟩, ⟨"§ 9, stk. 2", "B20230069505", "2", 3⟩]
def expectedExtFaults_B20230069505_0 : List ParaFault := []
theorem ext_verified_B20230069505_0 : checkExtParaRefsTo DkLaw.D.B20230069505.law extRefs_B20230069505_0 = expectedExtFaults_B20230069505_0 := by decide +kernel

end DkLaw.C.B20250152405
