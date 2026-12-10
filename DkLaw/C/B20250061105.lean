import DkLaw.Basic
import DkLaw.D.A20110090329
import DkLaw.D.A20250125429
import DkLaw.D.A20260020729

namespace DkLaw.C.B20250061105
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 48, stk. 1", "A20110090329", "45", 1⟩, ⟨"§ 48, stk. 1", "A20110090329", "49", 1⟩, ⟨"§ 48, stk. 1", "A20110090329", "73", 4⟩, ⟨"§ 48, stk. 1", "A20110090329", "75", 1⟩, ⟨"§ 48, stk. 1", "A20110090329", "81", 1⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 48, stk. 1", "A20110090329 § 45", "missing_para"⟩, ⟨"§ 48, stk. 1", "A20110090329 § 49", "missing_para"⟩, ⟨"§ 48, stk. 1", "A20110090329 § 73, stk. 4", "stk_out_of_range"⟩, ⟨"§ 48, stk. 1", "A20110090329 § 81", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 1", "A20250125429", "11 a", 0⟩, ⟨"§ 1", "A20250125429", "11", 1⟩, ⟨"§ 1", "A20250125429", "11", 2⟩, ⟨"§ 5", "A20250125429", "91", 0⟩, ⟨"§ 6, stk. 1", "A20250125429", "11 a", 0⟩, ⟨"§ 12", "A20250125429", "11 a", 0⟩, ⟨"§ 13, stk. 1", "A20250125429", "28", 0⟩, ⟨"§ 13, stk. 2", "A20250125429", "11 a", 2⟩, ⟨"§ 13, stk. 2", "A20250125429", "11 a", 3⟩, ⟨"§ 17, stk. 1", "A20250125429", "11 a", 3⟩, ⟨"§ 29", "A20250125429", "1", 1⟩, ⟨"§ 29", "A20250125429", "11 a", 3⟩, ⟨"§ 34, stk. 3", "A20250125429", "20", 0⟩, ⟨"§ 34, stk. 4", "A20250125429", "19 a", 0⟩, ⟨"§ 45, stk. 1", "A20250125429", "11", 2⟩, ⟨"§ 45, stk. 1", "A20250125429", "42", 2⟩, ⟨"§ 45, stk. 1", "A20250125429", "3", 1⟩, ⟨"§ 45, stk. 4", "A20250125429", "11", 2⟩, ⟨"§ 47", "A20250125429", "15", 2⟩, ⟨"§ 48, stk. 2", "A20250125429", "42", 2⟩, ⟨"§ 49, stk. 1", "A20250125429", "3", 1⟩, ⟨"§ 51", "A20250125429", "15", 2⟩, ⟨"§ 53", "A20250125429", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20250125429", "25", 3⟩, ⟨"Indledning (hjemmel)", "A20250125429", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20250125429", "92", 0⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20260020729", "115", 10⟩, ⟨"§ 48, stk. 4", "A20260020729", "115", 4⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20250061105
