import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20240090729
import DkLaw.D.A20240124329
import DkLaw.D.A20250001729
import DkLaw.D.A20250020729
import DkLaw.D.A20250044729
import DkLaw.D.A20250117629
import DkLaw.D.A20250122229
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029
import DkLaw.D.A20260042729
import DkLaw.D.A20260043229
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429
import DkLaw.D.B20240140305

namespace DkLaw.C.A20230001229
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 7, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 8, stk. 6", "A20240046029", "1", 0⟩, ⟨"§ 26, stk. 2", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 6, stk. 9", "A20240090729", "7", 0⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240124329", "2", 0⟩, ⟨"§ 1, stk. 1", "A20240124329", "15 d", 0⟩, ⟨"§ 1, stk. 1", "A20240124329", "42", 0⟩, ⟨"§ 1, stk. 1", "A20240124329", "51 a", 0⟩, ⟨"§ 1, stk. 1", "A20240124329", "50", 0⟩, ⟨"§ 1, stk. 2", "A20240124329", "52", 0⟩, ⟨"§ 3, stk. 1", "A20240124329", "51", 0⟩, ⟨"§ 3, stk. 1", "A20240124329", "42", 0⟩, ⟨"§ 6, stk. 3", "A20240124329", "53 a", 0⟩, ⟨"§ 6, stk. 3", "A20240124329", "53 b", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "53 a", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "53 b", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "51", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "15 d", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "53", 0⟩, ⟨"§ 7, stk. 3", "A20240124329", "41", 0⟩, ⟨"§ 8, stk. 4", "A20240124329", "25", 4⟩, ⟨"§ 8, stk. 4", "A20240124329", "25", 5⟩, ⟨"§ 8, stk. 4", "A20240124329", "29 a", 4⟩, ⟨"§ 8, stk. 4", "A20240124329", "29 a", 5⟩, ⟨"§ 8, stk. 4", "A20240124329", "38", 7⟩, ⟨"§ 8, stk. 6", "A20240124329", "53 a", 0⟩, ⟨"§ 8, stk. 6", "A20240124329", "53 b", 0⟩, ⟨"§ 8, stk. 6", "A20240124329", "51", 0⟩, ⟨"§ 8, stk. 6", "A20240124329", "15 d", 0⟩, ⟨"§ 8, stk. 6", "A20240124329", "53", 0⟩, ⟨"§ 10, stk. 4", "A20240124329", "14 a", 2⟩, ⟨"§ 10, stk. 4", "A20240124329", "14 a", 3⟩, ⟨"§ 10, stk. 5", "A20240124329", "41 a", 2⟩, ⟨"§ 10, stk. 5", "A20240124329", "25", 1⟩, ⟨"§ 10, stk. 5", "A20240124329", "26 a", 1⟩, ⟨"§ 10, stk. 5", "A20240124329", "25", 0⟩, ⟨"§ 10, stk. 5", "A20240124329", "29 a", 1⟩, ⟨"§ 10, stk. 5", "A20240124329", "33 a", 2⟩, ⟨"§ 10, stk. 6", "A20240124329", "41", 0⟩, ⟨"§ 10, stk. 6", "A20240124329", "41 a", 1⟩, ⟨"§ 15, stk. 7", "A20240124329", "12", 0⟩, ⟨"§ 15, stk. 7", "A20240124329", "12 a", 0⟩, ⟨"§ 15, stk. 7", "A20240124329", "11 a", 0⟩, ⟨"§ 15, stk. 7", "A20240124329", "15 a", 0⟩, ⟨"§ 15, stk. 7", "A20240124329", "15 b", 0⟩, ⟨"§ 15, stk. 7", "A20240124329", "13", 0⟩, ⟨"§ 16, stk. 1", "A20240124329", "12", 0⟩, ⟨"§ 16, stk. 1", "A20240124329", "12 a", 0⟩, ⟨"§ 16, stk. 1", "A20240124329", "13", 0⟩, ⟨"§ 16, stk. 1", "A20240124329", "11 a", 0⟩, ⟨"§ 16, stk. 1", "A20240124329", "15 a", 0⟩, ⟨"§ 16, stk. 1", "A20240124329", "15 b", 0⟩, ⟨"§ 16, stk. 6", "A20240124329", "12", 0⟩, ⟨"§ 16, stk. 6", "A20240124329", "12 a", 0⟩, ⟨"§ 16, stk. 6", "A20240124329", "13", 0⟩, ⟨"§ 16, stk. 6", "A20240124329", "11 a", 0⟩, ⟨"§ 16, stk. 6", "A20240124329", "15 a", 0⟩, ⟨"§ 16, stk. 6", "A20240124329", "15 b", 0⟩, ⟨"§ 17, stk. 1", "A20240124329", "41 a", 2⟩, ⟨"§ 22, stk. 1", "A20240124329", "12", 0⟩, ⟨"§ 22, stk. 1", "A20240124329", "12 a", 0⟩, ⟨"§ 22, stk. 1", "A20240124329", "13", 0⟩, ⟨"§ 22, stk. 1", "A20240124329", "42", 0⟩, ⟨"§ 22, stk. 1", "A20240124329", "11 a", 0⟩, ⟨"§ 22, stk. 1", "A20240124329", "15 a", 0⟩, ⟨"§ 22, stk. 1", "A20240124329", "15 b", 0⟩, ⟨"§ 23, stk. 2", "A20240124329", "12", 0⟩, ⟨"§ 23, stk. 2", "A20240124329", "12 a", 0⟩, ⟨"§ 23, stk. 2", "A20240124329", "13", 0⟩, ⟨"§ 23, stk. 2", "A20240124329", "42", 0⟩, ⟨"§ 23, stk. 2", "A20240124329", "11 a", 0⟩, ⟨"§ 23, stk. 2", "A20240124329", "15 a", 0⟩, ⟨"§ 23, stk. 2", "A20240124329", "15 b", 0⟩, ⟨"§ 23, stk. 4", "A20240124329", "22 d", 0⟩, ⟨"§ 23, stk. 4", "A20240124329", "22 f", 0⟩, ⟨"§ 23, stk. 4", "A20240124329", "41", 0⟩, ⟨"§ 23, stk. 4", "A20240124329", "41 a", 0⟩, ⟨"§ 25, stk. 2", "A20240124329", "41", 0⟩, ⟨"§ 25, stk. 2", "A20240124329", "41 a", 0⟩, ⟨"§ 31, stk. 1", "A20240124329", "38", 0⟩, ⟨"§ 37", "A20240124329", "41", 0⟩, ⟨"§ 38, stk. 1", "A20240124329", "52", 0⟩, ⟨"§ 40, stk. 1", "A20240124329", "30", 1⟩, ⟨"§ 40, stk. 2", "A20240124329", "30", 1⟩, ⟨"§ 40, stk. 3", "A20240124329", "30", 1⟩, ⟨"§ 40, stk. 4", "A20240124329", "30", 1⟩, ⟨"§ 40, stk. 6", "A20240124329", "30", 1⟩, ⟨"§ 40, stk. 7", "A20240124329", "30", 1⟩, ⟨"§ 40, stk. 8", "A20240124329", "2", 0⟩, ⟨"§ 40, stk. 9", "A20240124329", "30", 1⟩, ⟨"§ 40, stk. 14", "A20240124329", "41", 0⟩, ⟨"§ 41, stk. 1", "A20240124329", "30", 1⟩, ⟨"§ 41, stk. 2", "A20240124329", "30", 1⟩, ⟨"§ 41, stk. 4", "A20240124329", "30", 1⟩, ⟨"§ 41, stk. 5", "A20240124329", "2", 0⟩, ⟨"§ 41, stk. 6", "A20240124329", "30", 1⟩, ⟨"§ 41, stk. 8", "A20240124329", "41", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20240124329 § 50", "repealed_para"⟩]
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 10, stk. 6", "A20250001729", "7 a", 0⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020729", "1", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250044729_0 : List ExtParaRef := [⟨"§ 18 a, stk. 1", "A20250044729", "5", 3⟩]
def expectedExtFaults_A20250044729_0 : List ParaFault := []
theorem ext_verified_A20250044729_0 : checkExtParaRefsTo DkLaw.D.A20250044729.law extRefs_A20250044729_0 = expectedExtFaults_A20250044729_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20250117629", "4", 0⟩, ⟨"§ 6, stk. 2", "A20250117629", "5", 0⟩, ⟨"§ 6, stk. 2", "A20250117629", "8", 0⟩, ⟨"§ 7, stk. 5", "A20250117629", "4", 0⟩, ⟨"§ 7, stk. 5", "A20250117629", "5", 0⟩, ⟨"§ 7, stk. 5", "A20250117629", "8", 0⟩, ⟨"§ 14, stk. 4", "A20250117629", "4", 2⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 18, stk. 5", "A20250122229", "5 d", 0⟩, ⟨"§ 18, stk. 5", "A20250122229", "5 d", 4⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20250122829", "35 b", 3⟩, ⟨"§ 27, stk. 3", "A20250122829", "35 b", 3⟩, ⟨"§ 40, stk. 18", "A20250122829", "35 b", 3⟩, ⟨"§ 41, stk. 13", "A20250122829", "35 b", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 32, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250150029", "17 a", 0⟩, ⟨"§ 20, stk. 1", "A20250150029", "33", 1⟩, ⟨"§ 20, stk. 1", "A20250150029", "33", 2⟩, ⟨"§ 20, stk. 1", "A20250150029", "33 f", 2⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260042729", "89", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260043229", "307", 0⟩, ⟨"§ 1, stk. 2", "A20260043229", "253", 0⟩, ⟨"§ 1, stk. 2", "A20260043229", "258", 0⟩, ⟨"§ 14, stk. 1", "A20260043229", "5", 0⟩, ⟨"§ 18, stk. 1", "A20260043229", "204", 0⟩, ⟨"§ 40, stk. 3", "A20260043229", "304", 0⟩, ⟨"§ 40, stk. 3", "A20260043229", "307", 0⟩, ⟨"§ 40, stk. 4", "A20260043229", "304", 0⟩, ⟨"§ 40, stk. 4", "A20260043229", "307", 0⟩, ⟨"§ 40, stk. 6", "A20260043229", "304", 0⟩, ⟨"§ 40, stk. 6", "A20260043229", "307", 0⟩, ⟨"§ 41, stk. 1", "A20260043229", "304", 0⟩, ⟨"§ 41, stk. 1", "A20260043229", "307", 0⟩, ⟨"§ 41, stk. 2", "A20260043229", "304", 0⟩, ⟨"§ 41, stk. 2", "A20260043229", "307", 0⟩, ⟨"§ 41, stk. 4", "A20260043229", "304", 0⟩, ⟨"§ 41, stk. 4", "A20260043229", "307", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20260043229 § 307", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20260043229 § 253", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20260043229 § 258", "repealed_para"⟩, ⟨"§ 40, stk. 3", "A20260043229 § 304", "missing_para"⟩, ⟨"§ 40, stk. 3", "A20260043229 § 307", "missing_para"⟩, ⟨"§ 40, stk. 4", "A20260043229 § 304", "missing_para"⟩, ⟨"§ 40, stk. 4", "A20260043229 § 307", "missing_para"⟩, ⟨"§ 40, stk. 6", "A20260043229 § 304", "missing_para"⟩, ⟨"§ 40, stk. 6", "A20260043229 § 307", "missing_para"⟩, ⟨"§ 41, stk. 1", "A20260043229 § 304", "missing_para"⟩, ⟨"§ 41, stk. 1", "A20260043229 § 307", "missing_para"⟩, ⟨"§ 41, stk. 2", "A20260043229 § 304", "missing_para"⟩, ⟨"§ 41, stk. 2", "A20260043229 § 307", "missing_para"⟩, ⟨"§ 41, stk. 4", "A20260043229 § 304", "missing_para"⟩, ⟨"§ 41, stk. 4", "A20260043229 § 307", "missing_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20260084929", "27", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "1", 0⟩, ⟨"§ 1, stk. 2", "A20260098429", "3", 1⟩, ⟨"§ 18 a, stk. 1", "A20260098429", "5 d", 1⟩, ⟨"§ 18 a, stk. 1", "A20260098429", "18", 1⟩, ⟨"§ 18 a, stk. 1", "A20260098429", "31", 5⟩, ⟨"§ 18 a, stk. 1", "A20260098429", "8 a", 2⟩, ⟨"§ 19, stk. 1", "A20260098429", "4", 5⟩, ⟨"§ 19, stk. 2", "A20260098429", "8 a", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

def extRefs_B20240140305_0 : List ExtParaRef := [⟨"§ 40, stk. 3", "B20240140305", "6", 2⟩, ⟨"§ 41, stk. 1", "B20240140305", "6", 2⟩]
def expectedExtFaults_B20240140305_0 : List ParaFault := []
theorem ext_verified_B20240140305_0 : checkExtParaRefsTo DkLaw.D.B20240140305.law extRefs_B20240140305_0 = expectedExtFaults_B20240140305_0 := by decide +kernel

end DkLaw.C.A20230001229
