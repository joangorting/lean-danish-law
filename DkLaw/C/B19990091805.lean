import DkLaw.Basic
import DkLaw.D.A20110090329
import DkLaw.D.A20220034130
import DkLaw.D.A20260064129

namespace DkLaw.C.B19990091805
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20110090329", "45", 1⟩, ⟨"§ 1, stk. 1", "A20110090329", "49", 1⟩, ⟨"§ 1, stk. 1", "A20110090329", "73", 4⟩, ⟨"§ 1, stk. 1", "A20110090329", "75", 1⟩, ⟨"§ 1, stk. 1", "A20110090329", "81", 1⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20110090329 § 45", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20110090329 § 49", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20110090329 § 73, stk. 4", "stk_out_of_range"⟩, ⟨"§ 1, stk. 1", "A20110090329 § 81", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20220034130", "63 a", 0⟩, ⟨"§ 7, stk. 1", "A20220034130", "10", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20220034130 § 63 a", "missing_para"⟩]
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064129", "140", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20260064129 § 140", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B19990091805
