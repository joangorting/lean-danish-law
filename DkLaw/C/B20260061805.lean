import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260044229
import DkLaw.D.B20260060705

namespace DkLaw.C.B20260061805
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 18, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044229", "2", 2⟩, ⟨"§ 1, stk. 1", "A20260044229", "3", 0⟩, ⟨"§ 1, stk. 1", "A20260044229", "4", 0⟩, ⟨"§ 17", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20260060705_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20260060705", "2", 2⟩, ⟨"§ 1, stk. 2", "B20260060705", "2", 3⟩, ⟨"§ 1, stk. 2", "B20260060705", "2", 4⟩]
def expectedExtFaults_B20260060705_0 : List ParaFault := []
theorem ext_verified_B20260060705_0 : checkExtParaRefsTo DkLaw.D.B20260060705.law extRefs_B20260060705_0 = expectedExtFaults_B20260060705_0 := by decide +kernel

end DkLaw.C.B20260061805
