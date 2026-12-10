import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260044229
import DkLaw.D.A20260064129

namespace DkLaw.C.B20260101705
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 36, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 6", "A20260044229", "38", 0⟩, ⟨"§ 6", "A20260044229", "3", 0⟩, ⟨"§ 6", "A20260044229", "4", 0⟩, ⟨"§ 28, stk. 1", "A20260044229", "38", 0⟩, ⟨"§ 29, stk. 1", "A20260044229", "38", 0⟩, ⟨"§ 35", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "50", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "51", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "54", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "55", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 30, stk. 2", "A20260064129", "94", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20260101705
