import DkLaw.Basic
import DkLaw.D.A20260045329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20160120905
open DkLaw

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260045329", "5", 1⟩, ⟨"§ 1, stk. 2", "A20260045329", "5", 3⟩, ⟨"§ 1, stk. 4", "A20260045329", "16", 1⟩, ⟨"§ 1, stk. 4", "A20260045329", "16", 8⟩, ⟨"§ 1, stk. 4", "A20260045329", "16", 9⟩, ⟨"§ 1, stk. 4", "A20260045329", "18", 0⟩, ⟨"§ 2, stk. 3", "A20260045329", "27 a", 1⟩, ⟨"§ 2, stk. 3", "A20260045329", "27 a", 2⟩, ⟨"§ 2, stk. 3", "A20260045329", "27 a", 3⟩, ⟨"§ 6, stk. 1", "A20260045329", "51 c", 1⟩, ⟨"§ 6, stk. 2", "A20260045329", "19", 1⟩, ⟨"§ 6, stk. 3", "A20260045329", "16 a", 0⟩, ⟨"§ 8", "A20260045329", "5", 1⟩, ⟨"§ 8", "A20260045329", "5", 3⟩, ⟨"§ 10, stk. 2", "A20260045329", "53", 2⟩, ⟨"§ 11", "A20260045329", "53", 2⟩, ⟨"Indledning (hjemmel)", "A20260045329", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20260045329", "51 c", 2⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := [⟨"§ 2, stk. 3", "A20260045329 § 27 a", "repealed_para"⟩, ⟨"§ 2, stk. 3", "A20260045329 § 27 a", "repealed_para"⟩, ⟨"§ 2, stk. 3", "A20260045329 § 27 a", "repealed_para"⟩]
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260095329", "7", 0⟩, ⟨"§ 1, stk. 4", "A20260095329", "8", 0⟩, ⟨"§ 1, stk. 4", "A20260095329", "9 c", 3⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20160120905
