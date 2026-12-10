import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20160019329
import DkLaw.D.A20190092829
import DkLaw.D.A20200128129
import DkLaw.D.A20200135029
import DkLaw.D.A20210068629
import DkLaw.D.A20210134729
import DkLaw.D.A20210180729
import DkLaw.D.A20220034230
import DkLaw.D.A20220144629
import DkLaw.D.A20230151029
import DkLaw.D.A20250125429
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129

namespace DkLaw.C.A20220034130
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20140045929", "5", 1⟩, ⟨"§ 15, stk. 3", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20160019329_0 : List ExtParaRef := [⟨"§ 55", "A20160019329", "36", 0⟩]
def expectedExtFaults_A20160019329_0 : List ParaFault := []
theorem ext_verified_A20160019329_0 : checkExtParaRefsTo DkLaw.D.A20160019329.law extRefs_A20160019329_0 = expectedExtFaults_A20160019329_0 := by decide +kernel

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20190092829", "1", 0⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := []
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 113, stk. 3", "A20200128129", "3 b", 0⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 85, stk. 1", "A20200135029", "6 a", 0⟩, ⟨"§ 85, stk. 1", "A20200135029", "6 a", 6⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20210068629", "5", 0⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 19, stk. 5", "A20210134729", "26", 0⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 163, stk. 5", "A20210180729", "8", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 114, stk. 2", "A20220034230", "70", 1⟩, ⟨"§ 120, stk. 1", "A20220034230", "60", 0⟩, ⟨"§ 120, stk. 3", "A20220034230", "122", 0⟩, ⟨"§ 120, stk. 3", "A20220034230", "63", 0⟩, ⟨"§ 132, stk. 5", "A20220034230", "83", 3⟩, ⟨"§ 132, stk. 5", "A20220034230", "84", 4⟩, ⟨"§ 157, stk. 2", "A20220034230", "14", 1⟩, ⟨"§ 161, stk. 5", "A20220034230", "14", 1⟩, ⟨"§ 174, stk. 4", "A20220034230", "44", 2⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := [⟨"§ 120, stk. 3", "A20220034230 § 122", "missing_para"⟩, ⟨"§ 132, stk. 5", "A20220034230 § 84, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

def extRefs_A20220144629_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20220144629", "1", 4⟩, ⟨"§ 1, stk. 4", "A20220144629", "53", 2⟩, ⟨"§ 1, stk. 4", "A20220144629", "105", 0⟩, ⟨"§ 1, stk. 4", "A20220144629", "107", 0⟩, ⟨"§ 1, stk. 4", "A20220144629", "109", 0⟩, ⟨"§ 1, stk. 4", "A20220144629", "113", 0⟩, ⟨"§ 1, stk. 4", "A20220144629", "119", 0⟩, ⟨"§ 1, stk. 4", "A20220144629", "121", 0⟩, ⟨"§ 1, stk. 4", "A20220144629", "123", 0⟩, ⟨"§ 1, stk. 4", "A20220144629", "127", 3⟩, ⟨"§ 1, stk. 4", "A20220144629", "135", 0⟩, ⟨"§ 3", "A20220144629", "1", 2⟩]
def expectedExtFaults_A20220144629_0 : List ParaFault := [⟨"§ 1, stk. 4", "A20220144629 § 53, stk. 2", "stk_out_of_range"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 105", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 107", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 109", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 113", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 119", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 121", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 123", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 127", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20220144629 § 135", "missing_para"⟩]
theorem ext_verified_A20220144629_0 : checkExtParaRefsTo DkLaw.D.A20220144629.law extRefs_A20220144629_0 = expectedExtFaults_A20220144629_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 120, stk. 4", "A20230151029", "3", 1⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20250125429", "11", 1⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 182, stk. 1", "A20250129429", "119", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "119 b", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "134 a", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "180", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "181", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "192 a", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "244", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "252", 1⟩, ⟨"§ 182, stk. 1", "A20250129429", "260", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "266", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "276 a", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "281", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "288", 0⟩, ⟨"§ 182, stk. 1", "A20250129429", "291", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 199, stk. 2", "A20250129829", "343", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 163, stk. 5", "A20260020729", "5", 2⟩, ⟨"§ 164", "A20260020729", "5", 2⟩, ⟨"§ 171, stk. 2", "A20260020729", "5", 2⟩, ⟨"§ 182, stk. 3", "A20260020729", "5", 2⟩, ⟨"§ 196, stk. 4", "A20260020729", "61 a", 1⟩, ⟨"§ 196, stk. 4", "A20260020729", "168 a", 1⟩, ⟨"§ 196, stk. 4", "A20260020729", "168 b", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260064129", "140", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1, stk. 5", "A20260064129 § 140", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.A20220034130
