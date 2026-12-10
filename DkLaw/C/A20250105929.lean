import DkLaw.Basic
import DkLaw.D.A20230118129
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.A20250020729
import DkLaw.D.A20250028129
import DkLaw.D.A20250037029
import DkLaw.D.A20250105429
import DkLaw.D.A20250110429
import DkLaw.D.A20250117629
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250150029
import DkLaw.D.A20260043229
import DkLaw.D.A20260080829
import DkLaw.D.A20260084929
import DkLaw.D.A20260097029
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250105929
open DkLaw

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 2", "A20230118129", "2", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 46 b", "A20240001229", "66", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240046029", "43", 1⟩, ⟨"§ 1, stk. 2", "A20240046029", "49 a", 1⟩, ⟨"§ 1, stk. 2", "A20240046029", "43", 2⟩, ⟨"§ 1, stk. 2", "A20240046029", "49 a", 2⟩, ⟨"§ 1, stk. 2", "A20240046029", "49 a", 3⟩, ⟨"§ 1, stk. 2", "A20240046029", "49 d", 4⟩, ⟨"§ 1, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 1, stk. 2", "A20240046029", "2", 0⟩, ⟨"§ 2", "A20240046029", "43", 1⟩, ⟨"§ 25, stk. 4", "A20240046029", "1", 0⟩, ⟨"§ 25, stk. 4", "A20240046029", "2", 0⟩, ⟨"§ 29, stk. 1", "A20240046029", "65", 0⟩, ⟨"§ 41, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 41, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 41, stk. 1", "A20240046029", "5 a", 0⟩, ⟨"§ 47, stk. 1", "A20240046029", "3", 1⟩, ⟨"§ 47, stk. 1", "A20240046029", "3", 2⟩, ⟨"§ 47, stk. 1", "A20240046029", "3", 3⟩, ⟨"§ 49, stk. 1", "A20240046029", "3", 1⟩, ⟨"§ 49, stk. 2", "A20240046029", "3", 2⟩, ⟨"§ 49, stk. 2", "A20240046029", "3", 3⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2", "A20240124329", "19", 0⟩, ⟨"§ 2", "A20240124329", "56", 3⟩, ⟨"§ 2", "A20240124329", "56", 5⟩, ⟨"§ 5, stk. 2", "A20240124329", "19", 1⟩, ⟨"§ 9, stk. 1", "A20240124329", "30", 2⟩, ⟨"§ 9, stk. 1", "A20240124329", "30", 3⟩, ⟨"§ 9, stk. 1", "A20240124329", "30", 4⟩, ⟨"§ 9, stk. 1", "A20240124329", "2", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "5", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "7", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "8", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "9", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "15 b", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "53 a", 1⟩, ⟨"§ 9, stk. 1", "A20240124329", "53 a", 3⟩, ⟨"§ 9, stk. 1", "A20240124329", "53 a", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "29", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "31", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "20", 3⟩, ⟨"§ 9, stk. 1", "A20240124329", "30", 7⟩, ⟨"§ 9, stk. 1", "A20240124329", "34", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "25", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "28", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "30", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "19", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "25 a", 6⟩, ⟨"§ 9, stk. 1", "A20240124329", "22 e", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "30", 2⟩, ⟨"§ 11, stk. 1", "A20240124329", "30", 3⟩, ⟨"§ 11, stk. 1", "A20240124329", "30", 4⟩, ⟨"§ 11, stk. 1", "A20240124329", "11 a", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "15 b", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "29", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "25", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "28", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "30", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "31", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "53 a", 1⟩, ⟨"§ 11, stk. 1", "A20240124329", "53 a", 3⟩, ⟨"§ 11, stk. 1", "A20240124329", "53 a", 0⟩, ⟨"§ 11, stk. 1", "A20240124329", "25 a", 6⟩, ⟨"§ 11, stk. 1", "A20240124329", "22 e", 0⟩, ⟨"§ 19, stk. 1", "A20240124329", "50", 0⟩, ⟨"§ 50, stk. 1", "A20240124329", "11 a", 0⟩, ⟨"§ 50, stk. 1", "A20240124329", "12", 0⟩, ⟨"§ 50, stk. 1", "A20240124329", "14 a", 0⟩, ⟨"§ 50, stk. 1", "A20240124329", "15", 0⟩, ⟨"§ 50, stk. 1", "A20240124329", "51 a", 0⟩, ⟨"§ 50, stk. 1", "A20240124329", "51", 0⟩, ⟨"§ 50, stk. 2", "A20240124329", "53 a", 1⟩, ⟨"§ 50, stk. 2", "A20240124329", "53 a", 4⟩, ⟨"§ 54, stk. 2", "A20240124329", "18", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := [⟨"§ 19, stk. 1", "A20240124329 § 50", "repealed_para"⟩]
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20250020729", "4", 2⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250028129_0 : List ExtParaRef := [⟨"§ 11 a, stk. 1", "A20250028129", "9", 3⟩]
def expectedExtFaults_A20250028129_0 : List ParaFault := []
theorem ext_verified_A20250028129_0 : checkExtParaRefsTo DkLaw.D.A20250028129.law extRefs_A20250028129_0 = expectedExtFaults_A20250028129_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 15 b, stk. 1", "A20250037029", "14", 0⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 1, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 4, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 4, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 4, stk. 2", "A20250105429", "3", 0⟩, ⟨"§ 4, stk. 2", "A20250105429", "4", 0⟩, ⟨"§ 4, stk. 4", "A20250105429", "3", 0⟩, ⟨"§ 4, stk. 4", "A20250105429", "4", 0⟩, ⟨"§ 5, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 5, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 6, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 6, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 7", "A20250105429", "3", 0⟩, ⟨"§ 7", "A20250105429", "4", 0⟩, ⟨"§ 24, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 24, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 25, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 25, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 33", "A20250105429", "3", 0⟩, ⟨"§ 33", "A20250105429", "4", 0⟩, ⟨"§ 37, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 37, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 37, stk. 2", "A20250105429", "3", 0⟩, ⟨"§ 37, stk. 2", "A20250105429", "4", 0⟩, ⟨"§ 44, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 44, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 45, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 45, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 46, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 46, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 52, stk. 1", "A20250105429", "4", 4⟩, ⟨"§ 59, stk. 1", "A20250105429", "15", 2⟩, ⟨"§ 59, stk. 1", "A20250105429", "39", 0⟩, ⟨"§ 59, stk. 1", "A20250105429", "42", 3⟩, ⟨"§ 59, stk. 1", "A20250105429", "54", 1⟩, ⟨"§ 59, stk. 1", "A20250105429", "54", 2⟩, ⟨"§ 59, stk. 1", "A20250105429", "54", 3⟩, ⟨"§ 59, stk. 1", "A20250105429", "54", 4⟩, ⟨"§ 59, stk. 1", "A20250105429", "54", 5⟩, ⟨"§ 59, stk. 1", "A20250105429", "4", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := [⟨"§ 59, stk. 1", "A20250105429 § 39", "missing_para"⟩, ⟨"§ 59, stk. 1", "A20250105429 § 42", "missing_para"⟩, ⟨"§ 59, stk. 1", "A20250105429 § 54", "missing_para"⟩, ⟨"§ 59, stk. 1", "A20250105429 § 54", "missing_para"⟩, ⟨"§ 59, stk. 1", "A20250105429 § 54", "missing_para"⟩, ⟨"§ 59, stk. 1", "A20250105429 § 54", "missing_para"⟩, ⟨"§ 59, stk. 1", "A20250105429 § 54", "missing_para"⟩]
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250110429_0 : List ExtParaRef := [⟨"§ 29 a, stk. 1", "A20250110429", "2", 1⟩, ⟨"§ 29 a, stk. 1", "A20250110429", "2", 3⟩, ⟨"§ 29 a, stk. 2", "A20250110429", "2", 1⟩, ⟨"§ 29 b, stk. 1", "A20250110429", "2", 1⟩, ⟨"§ 29 b, stk. 1", "A20250110429", "2", 3⟩]
def expectedExtFaults_A20250110429_0 : List ParaFault := []
theorem ext_verified_A20250110429_0 : checkExtParaRefsTo DkLaw.D.A20250110429.law extRefs_A20250110429_0 = expectedExtFaults_A20250110429_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250117629", "4", 2⟩, ⟨"§ 13, stk. 2", "A20250117629", "22 a", 0⟩, ⟨"§ 13, stk. 2", "A20250117629", "22", 3⟩, ⟨"§ 19, stk. 2", "A20250117629", "29", 3⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 58, stk. 1", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 61, stk. 2", "A20250129829", "834", 0⟩, ⟨"§ 63", "A20250129829", "752", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250150029", "9", 4⟩, ⟨"§ 1, stk. 2", "A20250150029", "31", 3⟩, ⟨"§ 1, stk. 2", "A20250150029", "31", 1⟩, ⟨"§ 4, stk. 4", "A20250150029", "16", 0⟩, ⟨"§ 5, stk. 2", "A20250150029", "7 u", 0⟩, ⟨"§ 5, stk. 2", "A20250150029", "7 o", 1⟩, ⟨"§ 5, stk. 2", "A20250150029", "7 p", 0⟩, ⟨"§ 5, stk. 2", "A20250150029", "28", 0⟩, ⟨"§ 6, stk. 1", "A20250150029", "16", 4⟩, ⟨"§ 6, stk. 1", "A20250150029", "16", 5⟩, ⟨"§ 6, stk. 1", "A20250150029", "16", 6⟩, ⟨"§ 6, stk. 1", "A20250150029", "16", 9⟩, ⟨"§ 6, stk. 1", "A20250150029", "16 a", 5⟩, ⟨"§ 8, stk. 1", "A20250150029", "7 p", 0⟩, ⟨"§ 8, stk. 1", "A20250150029", "16", 0⟩, ⟨"§ 8, stk. 1", "A20250150029", "28", 0⟩, ⟨"§ 13, stk. 2", "A20250150029", "5", 9⟩, ⟨"§ 13, stk. 2", "A20250150029", "8", 3⟩, ⟨"§ 13, stk. 2", "A20250150029", "15 j", 0⟩, ⟨"§ 13, stk. 2", "A20250150029", "6", 0⟩, ⟨"§ 13, stk. 3", "A20250150029", "17 a", 0⟩, ⟨"§ 14, stk. 3", "A20250150029", "5", 9⟩, ⟨"§ 24, stk. 1", "A20250150029", "7 o", 1⟩, ⟨"§ 25, stk. 4", "A20250150029", "7", 0⟩, ⟨"§ 26, stk. 1", "A20250150029", "8 a", 0⟩, ⟨"§ 26, stk. 1", "A20250150029", "8 h", 0⟩, ⟨"§ 26, stk. 1", "A20250150029", "12", 1⟩, ⟨"§ 26, stk. 1", "A20250150029", "12", 2⟩, ⟨"§ 26, stk. 1", "A20250150029", "12", 3⟩, ⟨"§ 26, stk. 1", "A20250150029", "12", 4⟩, ⟨"§ 27", "A20250150029", "15 k", 4⟩, ⟨"§ 31, stk. 1", "A20250150029", "13", 0⟩, ⟨"§ 31, stk. 1", "A20250150029", "13", 1⟩, ⟨"§ 39", "A20250150029", "7 q", 1⟩, ⟨"§ 40", "A20250150029", "8 s", 0⟩, ⟨"§ 41, stk. 2", "A20250150029", "10", 1⟩, ⟨"§ 41, stk. 2", "A20250150029", "10", 2⟩, ⟨"§ 41, stk. 2", "A20250150029", "11", 1⟩, ⟨"§ 42, stk. 1", "A20250150029", "29", 0⟩, ⟨"§ 45, stk. 1", "A20250150029", "7 k", 0⟩, ⟨"§ 47, stk. 2", "A20250150029", "7 q", 1⟩, ⟨"§ 54, stk. 4", "A20250150029", "15 k", 4⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 15 b, stk. 2", "A20260043229", "43", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 32", "A20260080829", "31", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 15 a, stk. 2", "A20260084929", "19 c", 0⟩, ⟨"§ 15 a, stk. 2", "A20260084929", "22", 0⟩, ⟨"§ 15 a, stk. 2", "A20260084929", "19 b", 0⟩, ⟨"§ 15 a, stk. 2", "A20260084929", "21", 0⟩, ⟨"§ 18, stk. 2", "A20260084929", "19 a", 0⟩, ⟨"§ 18, stk. 2", "A20260084929", "19 b", 0⟩, ⟨"§ 18, stk. 2", "A20260084929", "19 c", 0⟩, ⟨"§ 19, stk. 1", "A20260084929", "19 a", 0⟩, ⟨"§ 19, stk. 1", "A20260084929", "19 b", 0⟩, ⟨"§ 19, stk. 1", "A20260084929", "19 c", 0⟩, ⟨"§ 28 a, stk. 1", "A20260084929", "2", 1⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20260097029", "33 b", 0⟩, ⟨"§ 10, stk. 1", "A20260097029", "33 e", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 51, stk. 1", "A20260098429", "3", 0⟩, ⟨"§ 51, stk. 2", "A20260098429", "3", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250105929
