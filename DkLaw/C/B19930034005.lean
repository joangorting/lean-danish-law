import DkLaw.Basic
import DkLaw.D.A20110090329
import DkLaw.D.A20260040229
import DkLaw.D.B20230164205

namespace DkLaw.C.B19930034005
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20110090329", "67", 1⟩, ⟨"§ 1, stk. 1", "A20110090329", "73 a", 0⟩, ⟨"§ 15, stk. 1", "A20110090329", "73 a", 5⟩, ⟨"§ 15, stk. 1", "A20110090329", "73 a", 6⟩, ⟨"§ 15, stk. 1", "A20110090329", "3 a", 3⟩, ⟨"§ 15, stk. 1", "A20110090329", "3 a", 4⟩, ⟨"§ 15, stk. 1", "A20110090329", "3 a", 5⟩, ⟨"§ 21, stk. 3", "A20110090329", "73 a", 5⟩, ⟨"§ 21, stk. 3", "A20110090329", "73 a", 6⟩, ⟨"§ 23, stk. 4", "A20110090329", "76 a", 0⟩, ⟨"§ 23, stk. 4", "A20110090329", "73 a", 0⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20110090329 § 67, stk. 1", "repealed_stk"⟩, ⟨"§ 1, stk. 1", "A20110090329 § 73 a", "repealed_para"⟩, ⟨"§ 15, stk. 1", "A20110090329 § 73 a", "repealed_para"⟩, ⟨"§ 15, stk. 1", "A20110090329 § 73 a", "repealed_para"⟩, ⟨"§ 15, stk. 1", "A20110090329 § 3 a", "missing_para"⟩, ⟨"§ 15, stk. 1", "A20110090329 § 3 a", "missing_para"⟩, ⟨"§ 15, stk. 1", "A20110090329 § 3 a", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20110090329 § 73 a", "repealed_para"⟩, ⟨"§ 21, stk. 3", "A20110090329 § 73 a", "repealed_para"⟩, ⟨"§ 23, stk. 4", "A20110090329 § 73 a", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 23, stk. 4", "A20260040229", "26", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_B20230164205_0 : List ExtParaRef := [⟨"§ 23, stk. 4", "B20230164205", "2", 1⟩]
def expectedExtFaults_B20230164205_0 : List ParaFault := []
theorem ext_verified_B20230164205_0 : checkExtParaRefsTo DkLaw.D.B20230164205.law extRefs_B20230164205_0 = expectedExtFaults_B20230164205_0 := by decide +kernel

end DkLaw.C.B19930034005
