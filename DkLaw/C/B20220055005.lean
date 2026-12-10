import DkLaw.Basic
import DkLaw.D.A20260020729
import DkLaw.D.A20260045329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20220055005
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20260020729", "61 a", 1⟩, ⟨"§ 20, stk. 2", "A20260020729", "61 a", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260045329", "2", 2⟩, ⟨"§ 1, stk. 2", "A20260045329", "2", 3⟩, ⟨"§ 1, stk. 2", "A20260045329", "2", 4⟩, ⟨"§ 1, stk. 2", "A20260045329", "2", 5⟩, ⟨"§ 1, stk. 2", "A20260045329", "2", 6⟩, ⟨"§ 2, stk. 5", "A20260045329", "6", 1⟩, ⟨"§ 2, stk. 6", "A20260045329", "6", 1⟩, ⟨"§ 3, stk. 1", "A20260045329", "7", 1⟩, ⟨"§ 3, stk. 2", "A20260045329", "7", 2⟩, ⟨"§ 5, stk. 1", "A20260045329", "8", 1⟩, ⟨"§ 5, stk. 2", "A20260045329", "8", 2⟩, ⟨"§ 7, stk. 1", "A20260045329", "8", 3⟩, ⟨"§ 7, stk. 8", "A20260045329", "8", 2⟩, ⟨"§ 7, stk. 9", "A20260045329", "8", 2⟩, ⟨"§ 9, stk. 2", "A20260045329", "10", 2⟩, ⟨"§ 10, stk. 1", "A20260045329", "57", 4⟩, ⟨"§ 14", "A20260045329", "53", 1⟩, ⟨"§ 15, stk. 1", "A20260045329", "10", 3⟩, ⟨"§ 15, stk. 1", "A20260045329", "4", 0⟩, ⟨"§ 15, stk. 4", "A20260045329", "10", 6⟩, ⟨"§ 17, stk. 1", "A20260045329", "30", 2⟩, ⟨"§ 18", "A20260045329", "10", 0⟩, ⟨"§ 18", "A20260045329", "4", 1⟩, ⟨"§ 18", "A20260045329", "12", 1⟩, ⟨"§ 21, stk. 1", "A20260045329", "18", 0⟩, ⟨"§ 21, stk. 2", "A20260045329", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20260045329", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20260045329", "10", 7⟩, ⟨"Indledning (hjemmel)", "A20260045329", "12", 7⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := [⟨"§ 17, stk. 1", "A20260045329 § 30", "repealed_para"⟩]
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 1, stk. 2", "A20260095329", "8", 0⟩, ⟨"§ 1, stk. 2", "A20260095329", "9 b", 0⟩, ⟨"§ 1, stk. 2", "A20260095329", "9 c", 0⟩, ⟨"§ 1, stk. 2", "A20260095329", "9 e", 0⟩, ⟨"§ 8, stk. 4", "A20260095329", "9", 1⟩, ⟨"§ 8, stk. 4", "A20260095329", "9 c", 1⟩, ⟨"§ 8, stk. 4", "A20260095329", "7", 0⟩, ⟨"§ 8, stk. 4", "A20260095329", "8", 0⟩, ⟨"§ 9, stk. 4", "A20260095329", "8", 0⟩, ⟨"§ 15, stk. 2", "A20260095329", "8", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20220055005
