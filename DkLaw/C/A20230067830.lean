import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A19360011630
import DkLaw.D.A20190042629
import DkLaw.D.A20190077429
import DkLaw.D.A20210025629
import DkLaw.D.A20210128429
import DkLaw.D.A20210180729
import DkLaw.D.A20230151029
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20240057229
import DkLaw.D.A20240104029
import DkLaw.D.A20250030729
import DkLaw.D.A20250150029
import DkLaw.D.A20260028529
import DkLaw.D.A20260094029
import DkLaw.D.A20260097029

namespace DkLaw.C.A20230067830
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A19220014930", "4", 0⟩, ⟨"§ 1, stk. 2", "A19220014930", "4", 0⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := []
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A19360011630_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A19360011630", "21", 0⟩]
def expectedExtFaults_A19360011630_0 : List ParaFault := []
theorem ext_verified_A19360011630_0 : checkExtParaRefsTo DkLaw.D.A19360011630.law extRefs_A19360011630_0 = expectedExtFaults_A19360011630_0 := by decide +kernel

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 32, stk. 2", "A20190042629", "88", 1⟩, ⟨"§ 32, stk. 2", "A20190042629", "88", 2⟩, ⟨"§ 32, stk. 2", "A20190042629", "88", 3⟩, ⟨"§ 32, stk. 2", "A20190042629", "88", 5⟩, ⟨"§ 32, stk. 2", "A20190042629", "87", 1⟩, ⟨"§ 32, stk. 2", "A20190042629", "87", 2⟩, ⟨"§ 32, stk. 2", "A20190042629", "87", 3⟩, ⟨"§ 32, stk. 2", "A20190042629", "87", 5⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20190077429_0 : List ExtParaRef := [⟨"§ 55, stk. 3", "A20190077429", "6", 0⟩]
def expectedExtFaults_A20190077429_0 : List ParaFault := []
theorem ext_verified_A20190077429_0 : checkExtParaRefsTo DkLaw.D.A20190077429.law extRefs_A20190077429_0 = expectedExtFaults_A20190077429_0 := by decide +kernel

def extRefs_A20210025629_0 : List ExtParaRef := [⟨"§ 67, stk. 4", "A20210025629", "5", 3⟩, ⟨"§ 69, stk. 2", "A20210025629", "61", 1⟩, ⟨"§ 69, stk. 2", "A20210025629", "3", 0⟩, ⟨"§ 69, stk. 3", "A20210025629", "61", 0⟩, ⟨"§ 69, stk. 3", "A20210025629", "3", 0⟩, ⟨"§ 70, stk. 3", "A20210025629", "61", 0⟩, ⟨"§ 70, stk. 3", "A20210025629", "3", 0⟩]
def expectedExtFaults_A20210025629_0 : List ParaFault := [⟨"§ 69, stk. 2", "A20210025629 § 61", "missing_para"⟩, ⟨"§ 69, stk. 3", "A20210025629 § 61", "missing_para"⟩, ⟨"§ 70, stk. 3", "A20210025629 § 61", "missing_para"⟩]
theorem ext_verified_A20210025629_0 : checkExtParaRefsTo DkLaw.D.A20210025629.law extRefs_A20210025629_0 = expectedExtFaults_A20210025629_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 26, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 51, stk. 3", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20210180729", "18", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230151029", "9", 1⟩, ⟨"§ 3, stk. 1", "A20230151029", "35", 2⟩, ⟨"§ 3, stk. 1", "A20230151029", "30", 1⟩, ⟨"§ 3, stk. 1", "A20230151029", "35", 1⟩, ⟨"§ 3, stk. 1", "A20230151029", "27", 0⟩, ⟨"§ 3, stk. 1", "A20230151029", "36", 0⟩, ⟨"§ 3, stk. 1", "A20230151029", "37", 1⟩, ⟨"§ 4, stk. 2", "A20230151029", "3", 1⟩, ⟨"§ 5, stk. 2", "A20230151029", "15", 2⟩, ⟨"§ 7, stk. 2", "A20230151029", "15", 2⟩, ⟨"§ 12, stk. 2", "A20230151029", "2", 1⟩, ⟨"§ 12, stk. 5", "A20230151029", "15", 2⟩, ⟨"§ 13, stk. 3", "A20230151029", "6", 1⟩, ⟨"§ 13, stk. 3", "A20230151029", "52", 0⟩, ⟨"§ 13, stk. 4", "A20230151029", "30", 0⟩, ⟨"§ 13, stk. 5", "A20230151029", "6", 1⟩, ⟨"§ 13, stk. 5", "A20230151029", "5", 0⟩, ⟨"§ 13, stk. 5", "A20230151029", "6", 0⟩, ⟨"§ 13, stk. 6", "A20230151029", "81", 7⟩, ⟨"§ 13, stk. 6", "A20230151029", "87", 0⟩, ⟨"§ 13, stk. 6", "A20230151029", "88", 0⟩, ⟨"§ 17, stk. 1", "A20230151029", "22", 0⟩, ⟨"§ 17, stk. 1", "A20230151029", "23", 0⟩, ⟨"§ 17, stk. 1", "A20230151029", "5", 2⟩, ⟨"§ 17, stk. 1", "A20230151029", "7", 2⟩, ⟨"§ 17, stk. 3", "A20230151029", "28", 2⟩, ⟨"§ 17, stk. 3", "A20230151029", "28", 3⟩, ⟨"§ 17, stk. 4", "A20230151029", "5", 0⟩, ⟨"§ 17, stk. 4", "A20230151029", "6", 0⟩, ⟨"§ 20, stk. 3", "A20230151029", "5", 0⟩, ⟨"§ 20, stk. 3", "A20230151029", "6", 0⟩, ⟨"§ 28, stk. 2", "A20230151029", "28", 2⟩, ⟨"§ 28, stk. 2", "A20230151029", "28", 3⟩, ⟨"§ 31, stk. 1", "A20230151029", "3", 1⟩, ⟨"§ 31, stk. 3", "A20230151029", "5", 0⟩, ⟨"§ 31, stk. 3", "A20230151029", "6", 0⟩, ⟨"§ 33, stk. 3", "A20230151029", "5", 0⟩, ⟨"§ 33, stk. 3", "A20230151029", "6", 0⟩, ⟨"§ 33, stk. 6", "A20230151029", "5", 0⟩, ⟨"§ 33, stk. 6", "A20230151029", "6", 0⟩, ⟨"§ 38, stk. 1", "A20230151029", "3", 1⟩, ⟨"§ 43, stk. 3", "A20230151029", "3", 1⟩, ⟨"§ 45, stk. 3", "A20230151029", "41", 2⟩, ⟨"§ 45, stk. 3", "A20230151029", "43", 3⟩, ⟨"§ 49, stk. 1", "A20230151029", "3", 1⟩, ⟨"§ 53, stk. 1", "A20230151029", "3", 1⟩, ⟨"§ 53, stk. 3", "A20230151029", "3", 1⟩, ⟨"§ 53, stk. 6", "A20230151029", "3", 1⟩, ⟨"§ 59, stk. 2", "A20230151029", "3", 1⟩, ⟨"§ 69, stk. 1", "A20230151029", "3", 1⟩, ⟨"§ 69, stk. 3", "A20230151029", "3", 1⟩, ⟨"§ 80, stk. 1", "A20230151029", "3", 1⟩, ⟨"§ 82, stk. 1", "A20230151029", "89 b", 0⟩, ⟨"§ 82, stk. 1", "A20230151029", "89 c", 0⟩, ⟨"§ 82, stk. 1", "A20230151029", "5", 0⟩, ⟨"§ 82, stk. 1", "A20230151029", "6", 0⟩, ⟨"§ 82, stk. 2", "A20230151029", "89 b", 0⟩, ⟨"§ 82, stk. 2", "A20230151029", "89 c", 0⟩, ⟨"§ 82, stk. 2", "A20230151029", "89 d", 4⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := [⟨"§ 45, stk. 3", "A20230151029 § 43, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 2, stk. 2", "A20240046029", "3", 2⟩, ⟨"§ 2, stk. 5", "A20240046029", "3", 1⟩, ⟨"§ 4, stk. 4", "A20240046029", "3", 1⟩, ⟨"§ 25, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 31, stk. 2", "A20240046029", "24 a", 0⟩, ⟨"§ 31, stk. 4", "A20240046029", "62 a", 0⟩, ⟨"§ 33, stk. 1", "A20240046029", "3", 1⟩, ⟨"§ 38, stk. 2", "A20240046029", "3", 1⟩, ⟨"§ 44", "A20240046029", "3", 1⟩, ⟨"§ 44", "A20240046029", "38", 2⟩, ⟨"§ 49, stk. 3", "A20240046029", "3", 1⟩, ⟨"§ 53, stk. 4", "A20240046029", "3", 1⟩, ⟨"§ 54", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 44", "A20240046029 § 38", "missing_para"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20240057229", "45", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 4, stk. 6", "A20240104029", "16 c", 4⟩, ⟨"§ 11, stk. 6", "A20240104029", "16 c", 4⟩, ⟨"§ 33, stk. 2", "A20240104029", "16 c", 0⟩, ⟨"§ 34, stk. 4", "A20240104029", "7", 2⟩, ⟨"§ 63, stk. 2", "A20240104029", "7", 1⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250030729_0 : List ExtParaRef := [⟨"§ 57, stk. 1", "A20250030729", "1", 1⟩]
def expectedExtFaults_A20250030729_0 : List ParaFault := []
theorem ext_verified_A20250030729_0 : checkExtParaRefsTo DkLaw.D.A20250030729.law extRefs_A20250030729_0 = expectedExtFaults_A20250030729_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 15, stk. 5", "A20250150029", "15 o", 1⟩, ⟨"§ 15, stk. 5", "A20250150029", "15 p", 1⟩, ⟨"§ 15, stk. 5", "A20250150029", "15 q", 1⟩, ⟨"§ 24, stk. 2", "A20250150029", "15 k", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 58, stk. 2", "A20260028529", "49 d", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 4, stk. 6", "A20260094029", "2", 3⟩, ⟨"§ 4, stk. 6", "A20260094029", "2", 4⟩, ⟨"§ 4, stk. 6", "A20260094029", "2", 5⟩, ⟨"§ 11, stk. 6", "A20260094029", "2", 3⟩, ⟨"§ 11, stk. 6", "A20260094029", "2", 4⟩, ⟨"§ 11, stk. 6", "A20260094029", "2", 5⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 53, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20230067830
