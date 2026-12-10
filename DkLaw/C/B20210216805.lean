import DkLaw.Basic
import DkLaw.D.A20210068629
import DkLaw.D.A20220120329

namespace DkLaw.C.B20210216805
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20210068629", "3", 2⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220120329", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 a", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 b", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "24", 2⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

end DkLaw.C.B20210216805
