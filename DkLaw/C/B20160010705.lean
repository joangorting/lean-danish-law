import DkLaw.Basic
import DkLaw.D.A20260045329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20160010705
open DkLaw

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260045329", "10", 1⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "40", 9⟩, ⟨"§ 1", "A20260095329", "42 a", 4⟩, ⟨"§ 2, stk. 2", "A20260095329", "42 a", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "42 a", 2⟩, ⟨"§ 2, stk. 4", "A20260095329", "42 a", 5⟩, ⟨"§ 2, stk. 4", "A20260095329", "42 a", 4⟩, ⟨"§ 3, stk. 1", "A20260095329", "40", 9⟩, ⟨"§ 5, stk. 1", "A20260095329", "42 b", 2⟩, ⟨"§ 5, stk. 1", "A20260095329", "42 b", 4⟩, ⟨"§ 5, stk. 1", "A20260095329", "42 b", 5⟩, ⟨"§ 5, stk. 1", "A20260095329", "42 b", 6⟩, ⟨"§ 5, stk. 1", "A20260095329", "42 b", 10⟩, ⟨"§ 5, stk. 1", "A20260095329", "42 b", 12⟩, ⟨"§ 5, stk. 1", "A20260095329", "42 b", 17⟩, ⟨"§ 6, stk. 1", "A20260095329", "42 a", 4⟩, ⟨"§ 6, stk. 1", "A20260095329", "46", 1⟩, ⟨"§ 6, stk. 2", "A20260095329", "46 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "42 a", 13⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20160010705
