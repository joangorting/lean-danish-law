import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260045329
import DkLaw.D.B20210267905

namespace DkLaw.C.B20210267805
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260001329", "24", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260045329", "42", 0⟩, ⟨"§ 1, stk. 1", "A20260045329", "43", 2⟩, ⟨"§ 1, stk. 3", "A20260045329", "43", 2⟩, ⟨"§ 2, stk. 1", "A20260045329", "43", 2⟩, ⟨"§ 6, stk. 1", "A20260045329", "44", 1⟩, ⟨"§ 6, stk. 2", "A20260045329", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260045329", "43", 4⟩, ⟨"Indledning (hjemmel)", "A20260045329", "44", 6⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_B20210267905_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "B20210267905", "4", 0⟩, ⟨"§ 9, stk. 2", "B20210267905", "5", 0⟩]
def expectedExtFaults_B20210267905_0 : List ParaFault := []
theorem ext_verified_B20210267905_0 : checkExtParaRefsTo DkLaw.D.B20210267905.law extRefs_B20210267905_0 = expectedExtFaults_B20210267905_0 := by decide +kernel

end DkLaw.C.B20210267805
