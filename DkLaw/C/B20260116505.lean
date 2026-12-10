import DkLaw.Basic
import DkLaw.D.A20220120329
import DkLaw.D.A20260075930
import DkLaw.D.A20260096429

namespace DkLaw.C.B20260116505
open DkLaw

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220120329", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 a", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 b", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 c", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "24", 2⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

def extRefs_A20260075930_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260075930", "4", 0⟩]
def expectedExtFaults_A20260075930_0 : List ParaFault := []
theorem ext_verified_A20260075930_0 : checkExtParaRefsTo DkLaw.D.A20260075930.law extRefs_A20260075930_0 = expectedExtFaults_A20260075930_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 27, stk. 4", "A20260096429", "50 a", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.B20260116505
