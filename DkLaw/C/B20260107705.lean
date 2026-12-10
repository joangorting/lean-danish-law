import DkLaw.Basic
import DkLaw.D.A20260097529
import DkLaw.D.A20260107230

namespace DkLaw.C.B20260107705
open DkLaw

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260097529", "29", 3⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

def extRefs_A20260107230_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20260107230", "2", 2⟩, ⟨"§ 2, stk. 5", "A20260107230", "2", 3⟩, ⟨"§ 2, stk. 5", "A20260107230", "2", 4⟩, ⟨"§ 6, stk. 1", "A20260107230", "6", 2⟩, ⟨"§ 6, stk. 1", "A20260107230", "6", 4⟩, ⟨"§ 7, stk. 2", "A20260107230", "7", 1⟩, ⟨"§ 7, stk. 3", "A20260107230", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20260107230", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20260107230", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20260107230", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20260107230", "12", 0⟩]
def expectedExtFaults_A20260107230_0 : List ParaFault := []
theorem ext_verified_A20260107230_0 : checkExtParaRefsTo DkLaw.D.A20260107230.law extRefs_A20260107230_0 = expectedExtFaults_A20260107230_0 := by decide +kernel

end DkLaw.C.B20260107705
