import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260001329
import DkLaw.D.A20260045329

namespace DkLaw.C.B20210267905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20140043329", "3", 1⟩, ⟨"§ 17, stk. 2", "A20140043329", "6", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20260001329", "16 a", 3⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260045329", "44", 1⟩, ⟨"§ 2, stk. 2", "A20260045329", "44", 1⟩, ⟨"§ 2, stk. 4", "A20260045329", "44", 3⟩, ⟨"§ 3", "A20260045329", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260045329", "44", 6⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.B20210267905
