import DkLaw.Basic
import DkLaw.D.A20110090329
import DkLaw.D.A20190077429
import DkLaw.D.A20210068629
import DkLaw.D.A20210180729
import DkLaw.D.A20220034130
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129

namespace DkLaw.C.A20190092829
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 113, stk. 1", "A20110090329", "17", 0⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 113, stk. 1", "A20110090329 § 17", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20190077429_0 : List ExtParaRef := [⟨"§ 68", "A20190077429", "7", 1⟩, ⟨"§ 68", "A20190077429", "8", 0⟩]
def expectedExtFaults_A20190077429_0 : List ParaFault := []
theorem ext_verified_A20190077429_0 : checkExtParaRefsTo DkLaw.D.A20190077429.law extRefs_A20190077429_0 = expectedExtFaults_A20190077429_0 := by decide +kernel

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20210068629", "5", 0⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 71, stk. 4", "A20210180729", "8", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 98, stk. 1", "A20220034130", "109", 2⟩, ⟨"§ 98, stk. 2", "A20220034130", "109", 3⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 90, stk. 1", "A20250129429", "119", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "134 a", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "180", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "181", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "192 a", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "244", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "252", 1⟩, ⟨"§ 90, stk. 1", "A20250129429", "260", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "266", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "276 a", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "281", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "288", 0⟩, ⟨"§ 90, stk. 1", "A20250129429", "291", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 98, stk. 4", "A20250129829", "60", 1⟩, ⟨"§ 98, stk. 4", "A20250129829", "61", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "143", 0⟩, ⟨"§ 4, stk. 3", "A20260020729", "63", 0⟩, ⟨"§ 4, stk. 3", "A20260020729", "37 b", 0⟩, ⟨"§ 4, stk. 4", "A20260020729", "62 a", 1⟩, ⟨"§ 4, stk. 4", "A20260020729", "101 a", 1⟩, ⟨"§ 9, stk. 1", "A20260020729", "129", 4⟩, ⟨"§ 9, stk. 3", "A20260020729", "62 a", 1⟩, ⟨"§ 9, stk. 3", "A20260020729", "98 c", 2⟩, ⟨"§ 25, stk. 1", "A20260020729", "51 a", 4⟩, ⟨"§ 29", "A20260020729", "75 p", 0⟩, ⟨"§ 41", "A20260020729", "75 o", 0⟩, ⟨"§ 52, stk. 2", "A20260020729", "129", 4⟩, ⟨"§ 52, stk. 3", "A20260020729", "129", 4⟩, ⟨"§ 53, stk. 1", "A20260020729", "129", 4⟩, ⟨"§ 54, stk. 1", "A20260020729", "129", 4⟩, ⟨"§ 85, stk. 1", "A20260020729", "61 a", 1⟩, ⟨"§ 85, stk. 3", "A20260020729", "101 a", 1⟩, ⟨"§ 86, stk. 1", "A20260020729", "61 a", 4⟩, ⟨"§ 86, stk. 1", "A20260020729", "168 a", 0⟩, ⟨"§ 87, stk. 5", "A20260020729", "62 a", 1⟩, ⟨"§ 87, stk. 5", "A20260020729", "62 a", 3⟩, ⟨"§ 87, stk. 5", "A20260020729", "62 a", 4⟩, ⟨"§ 87, stk. 5", "A20260020729", "62 a", 5⟩, ⟨"§ 101, stk. 1", "A20260020729", "51", 1⟩, ⟨"§ 110, stk. 1", "A20260020729", "2", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := [⟨"§ 29", "A20260020729 § 75 p", "missing_para"⟩, ⟨"§ 41", "A20260020729 § 75 o", "missing_para"⟩]
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 37", "A20260064129", "102", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.A20190092829
