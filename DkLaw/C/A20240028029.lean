import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20230118129
import DkLaw.D.A20240025429
import DkLaw.D.A20240102129
import DkLaw.D.A20250122129
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250150029
import DkLaw.D.A20260020629
import DkLaw.D.A20260045329
import DkLaw.D.A20260066729
import DkLaw.D.A20260068029
import DkLaw.D.A20260070529
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260094029
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629
import DkLaw.D.A20260102429
import DkLaw.D.B20260011205

namespace DkLaw.C.A20240028029
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 122, stk. 5", "A20170100229", "1", 1⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 139, stk. 1", "A20230118129", "5", 0⟩, ⟨"§ 139, stk. 1", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 4", "A20240025429", "17 a", 0⟩, ⟨"§ 5", "A20240025429", "17 a", 0⟩, ⟨"§ 126, stk. 2", "A20240025429", "9", 0⟩, ⟨"§ 126, stk. 2", "A20240025429", "12", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 105, stk. 5", "A20240102129", "6 a", 0⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250122129", "13 e", 0⟩, ⟨"§ 43", "A20250122129", "12", 0⟩, ⟨"§ 47, stk. 3", "A20250122129", "12", 0⟩, ⟨"§ 107", "A20250122129", "7", 0⟩, ⟨"§ 107", "A20250122129", "27", 0⟩, ⟨"§ 107", "A20250122129", "24", 2⟩, ⟨"§ 107", "A20250122129", "27", 3⟩, ⟨"§ 107", "A20250122129", "24", 1⟩, ⟨"§ 107", "A20250122129", "24 a", 1⟩, ⟨"§ 107", "A20250122129", "24 c", 1⟩, ⟨"§ 109, stk. 1", "A20250122129", "24 a", 0⟩, ⟨"§ 109, stk. 2", "A20250122129", "13 d", 0⟩, ⟨"§ 109, stk. 2", "A20250122129", "24", 1⟩, ⟨"§ 110, stk. 2", "A20250122129", "24 b", 1⟩, ⟨"§ 124, stk. 3", "A20250122129", "49", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := [⟨"§ 109, stk. 2", "A20250122129 § 13 d", "repealed_para"⟩]
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 125, stk. 2", "A20250129429", "101 a", 1⟩, ⟨"§ 125, stk. 2", "A20250129429", "114 c", 3⟩, ⟨"§ 125, stk. 2", "A20250129429", "114 d", 0⟩, ⟨"§ 125, stk. 2", "A20250129429", "114 e", 0⟩, ⟨"§ 125, stk. 2", "A20250129429", "114 g", 0⟩, ⟨"§ 125, stk. 2", "A20250129429", "114 j", 1⟩, ⟨"§ 128", "A20250129429", "101 a", 1⟩, ⟨"§ 128", "A20250129429", "114 c", 3⟩, ⟨"§ 128", "A20250129429", "114 d", 0⟩, ⟨"§ 128", "A20250129429", "114 e", 0⟩, ⟨"§ 128", "A20250129429", "114 g", 0⟩, ⟨"§ 128", "A20250129429", "114 j", 1⟩, ⟨"§ 129, stk. 2", "A20250129429", "101 a", 1⟩, ⟨"§ 129, stk. 2", "A20250129429", "114 c", 3⟩, ⟨"§ 129, stk. 2", "A20250129429", "114 d", 0⟩, ⟨"§ 129, stk. 2", "A20250129429", "114 e", 0⟩, ⟨"§ 129, stk. 2", "A20250129429", "114 g", 0⟩, ⟨"§ 129, stk. 2", "A20250129429", "114 j", 1⟩, ⟨"§ 131, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 131, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 131, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 131, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 131, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 131, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 132, stk. 1", "A20250129429", "81 a", 0⟩, ⟨"§ 132, stk. 1", "A20250129429", "244", 2⟩, ⟨"§ 132, stk. 1", "A20250129429", "245", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 132 a, stk. 1", "A20250129829", "757", 0⟩, ⟨"§ 132 a, stk. 2", "A20250129829", "757", 0⟩, ⟨"§ 132 a, stk. 4", "A20250129829", "757", 0⟩, ⟨"§ 132 a, stk. 5", "A20250129829", "757", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 175, stk. 2", "A20250150029", "9 c", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 110, stk. 1", "A20260020629", "6", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "6", 2⟩, ⟨"§ 110, stk. 1", "A20260020629", "7", 0⟩, ⟨"§ 110, stk. 1", "A20260020629", "8", 0⟩, ⟨"§ 110, stk. 1", "A20260020629", "9", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "13", 0⟩, ⟨"§ 110, stk. 1", "A20260020629", "14", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "14", 2⟩, ⟨"§ 110, stk. 1", "A20260020629", "14 a", 0⟩, ⟨"§ 110, stk. 1", "A20260020629", "20", 0⟩, ⟨"§ 110, stk. 1", "A20260020629", "21", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "21", 2⟩, ⟨"§ 110, stk. 1", "A20260020629", "21 b", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "21 b", 2⟩, ⟨"§ 110, stk. 1", "A20260020629", "21 b", 3⟩, ⟨"§ 110, stk. 1", "A20260020629", "21 c", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "21 c", 2⟩, ⟨"§ 110, stk. 1", "A20260020629", "21 c", 3⟩, ⟨"§ 110, stk. 1", "A20260020629", "21 c", 4⟩, ⟨"§ 110, stk. 1", "A20260020629", "23 b", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "23 b", 2⟩, ⟨"§ 110, stk. 1", "A20260020629", "23 b", 3⟩, ⟨"§ 110, stk. 1", "A20260020629", "23 c", 1⟩, ⟨"§ 110, stk. 1", "A20260020629", "23 c", 2⟩, ⟨"§ 114, stk. 1", "A20260020629", "6", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "6", 2⟩, ⟨"§ 114, stk. 1", "A20260020629", "7", 0⟩, ⟨"§ 114, stk. 1", "A20260020629", "8", 0⟩, ⟨"§ 114, stk. 1", "A20260020629", "9", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "13", 0⟩, ⟨"§ 114, stk. 1", "A20260020629", "14", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "14", 2⟩, ⟨"§ 114, stk. 1", "A20260020629", "14 a", 0⟩, ⟨"§ 114, stk. 1", "A20260020629", "20", 0⟩, ⟨"§ 114, stk. 1", "A20260020629", "21", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "21", 2⟩, ⟨"§ 114, stk. 1", "A20260020629", "21 b", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "21 b", 2⟩, ⟨"§ 114, stk. 1", "A20260020629", "21 b", 3⟩, ⟨"§ 114, stk. 1", "A20260020629", "21 c", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "21 c", 2⟩, ⟨"§ 114, stk. 1", "A20260020629", "21 c", 3⟩, ⟨"§ 114, stk. 1", "A20260020629", "21 c", 4⟩, ⟨"§ 114, stk. 1", "A20260020629", "23 b", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "23 b", 2⟩, ⟨"§ 114, stk. 1", "A20260020629", "23 b", 3⟩, ⟨"§ 114, stk. 1", "A20260020629", "23 c", 1⟩, ⟨"§ 114, stk. 1", "A20260020629", "23 c", 2⟩, ⟨"§ 124, stk. 3", "A20260020629", "34", 0⟩, ⟨"§ 124, stk. 6", "A20260020629", "34", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 156", "A20260045329", "23 c", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 38 a, stk. 1", "A20260066729", "18 a", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 158, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 204, stk. 1", "A20260068029", "59 a", 0⟩, ⟨"§ 207, stk. 2", "A20260068029", "59 b", 0⟩, ⟨"§ 207, stk. 3", "A20260068029", "59 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260070529_0 : List ExtParaRef := [⟨"§ 122, stk. 3", "A20260070529", "11", 2⟩, ⟨"§ 122, stk. 4", "A20260070529", "11", 2⟩]
def expectedExtFaults_A20260070529_0 : List ParaFault := []
theorem ext_verified_A20260070529_0 : checkExtParaRefsTo DkLaw.D.A20260070529.law extRefs_A20260070529_0 = expectedExtFaults_A20260070529_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20260079329", "75", 5⟩, ⟨"§ 27, stk. 4", "A20260079329", "13", 9⟩, ⟨"§ 56, stk. 1", "A20260079329", "5", 0⟩, ⟨"§ 62, stk. 2", "A20260079329", "23", 2⟩, ⟨"§ 124, stk. 3", "A20260079329", "69 j", 0⟩, ⟨"§ 124, stk. 5", "A20260079329", "74 a", 0⟩, ⟨"§ 124, stk. 5", "A20260079329", "74 d", 0⟩, ⟨"§ 130", "A20260079329", "10 b", 0⟩, ⟨"§ 130", "A20260079329", "10 c", 0⟩, ⟨"§ 131, stk. 1", "A20260079329", "22", 2⟩, ⟨"§ 131, stk. 1", "A20260079329", "22", 3⟩, ⟨"§ 131, stk. 3", "A20260079329", "22", 2⟩, ⟨"§ 131, stk. 3", "A20260079329", "22", 3⟩, ⟨"§ 132, stk. 1", "A20260079329", "22", 2⟩, ⟨"§ 132, stk. 1", "A20260079329", "22", 3⟩, ⟨"§ 132, stk. 3", "A20260079329", "22", 2⟩, ⟨"§ 132, stk. 3", "A20260079329", "22", 3⟩, ⟨"§ 132 a, stk. 1", "A20260079329", "22", 2⟩, ⟨"§ 132 a, stk. 3", "A20260079329", "22", 2⟩, ⟨"§ 202, stk. 3", "A20260079329", "107", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 62, stk. 2", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 131, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 131, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 131, stk. 3", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 131, stk. 3", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 132, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 132, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 132, stk. 3", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 132, stk. 3", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 132 a, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 132 a, stk. 3", "A20260079329 § 22", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 100, stk. 1", "A20260080829", "55", 0⟩, ⟨"§ 100, stk. 1", "A20260080829", "56", 0⟩, ⟨"§ 123, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 123, stk. 1", "A20260080829", "124", 1⟩, ⟨"§ 123, stk. 1", "A20260080829", "124", 2⟩, ⟨"§ 123, stk. 1", "A20260080829", "124", 3⟩, ⟨"§ 123, stk. 1", "A20260080829", "124", 4⟩, ⟨"§ 124, stk. 3", "A20260080829", "47", 0⟩, ⟨"§ 198, stk. 1", "A20260080829", "175", 1⟩, ⟨"§ 198, stk. 1", "A20260080829", "79", 1⟩, ⟨"§ 207, stk. 1", "A20260080829", "98", 0⟩, ⟨"§ 207, stk. 1", "A20260080829", "99", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 123, stk. 1", "A20260080829 § 124", "missing_para"⟩, ⟨"§ 123, stk. 1", "A20260080829 § 124", "missing_para"⟩, ⟨"§ 123, stk. 1", "A20260080829 § 124", "missing_para"⟩, ⟨"§ 123, stk. 1", "A20260080829 § 124", "missing_para"⟩, ⟨"§ 198, stk. 1", "A20260080829 § 175", "missing_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 125, stk. 4", "A20260094029", "18 a", 7⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 112, stk. 3", "A20260097029", "1 a", 0⟩, ⟨"§ 116, stk. 1", "A20260097029", "26 g", 0⟩, ⟨"§ 116, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 119, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 126, stk. 1", "A20260097029", "26 g", 0⟩, ⟨"§ 126, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 133, stk. 6", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 138, stk. 1", "A20260097629", "15", 1⟩, ⟨"§ 138, stk. 3", "A20260097629", "15", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 125, stk. 2", "A20260102429", "2 b", 1⟩, ⟨"§ 127, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 128", "A20260102429", "2 b", 1⟩, ⟨"§ 129, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 129, stk. 2", "A20260102429", "2 b", 1⟩, ⟨"§ 131, stk. 1", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

def extRefs_B20260011205_0 : List ExtParaRef := [⟨"§ 209, stk. 9", "B20260011205", "10", 6⟩, ⟨"§ 209, stk. 9", "B20260011205", "10", 7⟩]
def expectedExtFaults_B20260011205_0 : List ParaFault := [⟨"§ 209, stk. 9", "B20260011205 § 10", "missing_para"⟩, ⟨"§ 209, stk. 9", "B20260011205 § 10", "missing_para"⟩]
theorem ext_verified_B20260011205_0 : checkExtParaRefsTo DkLaw.D.B20260011205.law extRefs_B20260011205_0 = expectedExtFaults_B20260011205_0 := by decide +kernel

end DkLaw.C.A20240028029
