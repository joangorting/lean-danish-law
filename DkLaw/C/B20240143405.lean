import DkLaw.Basic
import DkLaw.D.A20240126829
import DkLaw.D.A20250103129
import DkLaw.D.A20260001329

namespace DkLaw.C.B20240143405
open DkLaw

def extRefs_A20240126829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240126829", "36", 7⟩, ⟨"Indledning (hjemmel)", "A20240126829", "39", 4⟩]
def expectedExtFaults_A20240126829_0 : List ParaFault := []
theorem ext_verified_A20240126829_0 : checkExtParaRefsTo DkLaw.D.A20240126829.law extRefs_A20240126829_0 = expectedExtFaults_A20240126829_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250103129", "11", 0⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260001329", "16", 0⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 1⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 2⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 3⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 4⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 6⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 7⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 8⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 9⟩, ⟨"§ 2, stk. 2", "A20260001329", "16 a", 10⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20240143405
