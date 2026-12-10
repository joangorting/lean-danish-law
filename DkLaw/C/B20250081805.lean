import DkLaw.Basic
import DkLaw.D.A20050008829
import DkLaw.D.A20110090329
import DkLaw.D.A20250125429
import DkLaw.D.A20260020729

namespace DkLaw.C.B20250081805
open DkLaw

def extRefs_A20050008829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20050008829", "2", 0⟩, ⟨"§ 4, stk. 1", "A20050008829", "2", 1⟩]
def expectedExtFaults_A20050008829_0 : List ParaFault := []
theorem ext_verified_A20050008829_0 : checkExtParaRefsTo DkLaw.D.A20050008829.law extRefs_A20050008829_0 = expectedExtFaults_A20050008829_0 := by decide +kernel

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20110090329", "43", 0⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20110090329 § 43", "missing_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250125429", "19 a", 1⟩, ⟨"§ 4, stk. 1", "A20250125429", "24 b", 0⟩, ⟨"§ 7, stk. 5", "A20250125429", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20250125429", "99 a", 4⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260020729", "115", 1⟩, ⟨"§ 4, stk. 1", "A20260020729", "115", 2⟩, ⟨"§ 4, stk. 1", "A20260020729", "115", 3⟩, ⟨"§ 4, stk. 1", "A20260020729", "115", 4⟩, ⟨"§ 4, stk. 1", "A20260020729", "115", 5⟩, ⟨"§ 4, stk. 1", "A20260020729", "115", 6⟩, ⟨"§ 4, stk. 1", "A20260020729", "91", 0⟩, ⟨"§ 4, stk. 1", "A20260020729", "98 a", 0⟩, ⟨"§ 4, stk. 1", "A20260020729", "96 b", 0⟩, ⟨"§ 4, stk. 1", "A20260020729", "179", 0⟩, ⟨"§ 6", "A20260020729", "92", 0⟩, ⟨"§ 7, stk. 1", "A20260020729", "127", 0⟩, ⟨"§ 7, stk. 1", "A20260020729", "91", 14⟩, ⟨"§ 7, stk. 2", "A20260020729", "127", 0⟩, ⟨"§ 7, stk. 4", "A20260020729", "115", 6⟩, ⟨"§ 7, stk. 4", "A20260020729", "98 a", 0⟩, ⟨"§ 13, stk. 3", "A20260020729", "91", 0⟩, ⟨"§ 13, stk. 3", "A20260020729", "115", 1⟩, ⟨"§ 13, stk. 3", "A20260020729", "115", 2⟩, ⟨"§ 13, stk. 3", "A20260020729", "115", 3⟩, ⟨"§ 13, stk. 3", "A20260020729", "115", 4⟩, ⟨"§ 13, stk. 3", "A20260020729", "115", 5⟩, ⟨"§ 13, stk. 3", "A20260020729", "115", 6⟩, ⟨"Indledning (hjemmel)", "A20260020729", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20260020729", "143", 3⟩, ⟨"Indledning (hjemmel)", "A20260020729", "177", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "179", 13⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20250081805
