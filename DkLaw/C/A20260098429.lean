import DkLaw.Basic
import DkLaw.D.A20140128430
import DkLaw.D.A20190013229
import DkLaw.D.A20210128429
import DkLaw.D.A20230001129
import DkLaw.D.A20230001229
import DkLaw.D.A20230027129
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029
import DkLaw.D.A20240124329
import DkLaw.D.A20250020729
import DkLaw.D.A20250026529
import DkLaw.D.A20250033129
import DkLaw.D.A20250044729
import DkLaw.D.A20250047729
import DkLaw.D.A20250108929
import DkLaw.D.A20250117629
import DkLaw.D.A20250122229
import DkLaw.D.A20250122829
import DkLaw.D.A20250150029
import DkLaw.D.A20250153929
import DkLaw.D.A20250154529
import DkLaw.D.A20260020729
import DkLaw.D.A20260040229
import DkLaw.D.A20260043229
import DkLaw.D.A20260046329
import DkLaw.D.A20260046829
import DkLaw.D.A20260054429
import DkLaw.D.A20260063929
import DkLaw.D.A20260084929

namespace DkLaw.C.A20260098429
open DkLaw

def extRefs_A20140128430_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20140128430", "7", 0⟩]
def expectedExtFaults_A20140128430_0 : List ParaFault := []
theorem ext_verified_A20140128430_0 : checkExtParaRefsTo DkLaw.D.A20140128430.law extRefs_A20140128430_0 = expectedExtFaults_A20140128430_0 := by decide +kernel

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 2 c, stk. 8", "A20190013229", "6", 3⟩, ⟨"§ 5 d, stk. 9", "A20190013229", "5", 0⟩, ⟨"§ 8, stk. 2", "A20190013229", "6 a", 0⟩, ⟨"§ 8, stk. 2", "A20190013229", "6 c", 0⟩, ⟨"§ 12 a, stk. 1", "A20190013229", "6", 3⟩, ⟨"§ 31 a, stk. 7", "A20190013229", "6 a", 0⟩, ⟨"§ 31 a, stk. 7", "A20190013229", "6 c", 0⟩, ⟨"§ 35 l, stk. 2", "A20190013229", "6 a", 0⟩, ⟨"§ 35 l, stk. 2", "A20190013229", "6 c", 0⟩, ⟨"§ 35 o", "A20190013229", "4", 4⟩, ⟨"§ 35 o", "A20190013229", "4", 5⟩, ⟨"§ 35 o", "A20190013229", "4", 6⟩, ⟨"§ 35 o", "A20190013229", "4", 7⟩, ⟨"§ 35 o", "A20190013229", "4", 8⟩, ⟨"§ 35 o", "A20190013229", "4", 9⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := [⟨"§ 35 o", "A20190013229 § 4, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230001129_0 : List ExtParaRef := [⟨"§ 12 d, stk. 4", "A20230001129", "1", 2⟩]
def expectedExtFaults_A20230001129_0 : List ParaFault := []
theorem ext_verified_A20230001129_0 : checkExtParaRefsTo DkLaw.D.A20230001129.law extRefs_A20230001129_0 = expectedExtFaults_A20230001129_0 := by decide +kernel

def extRefs_A20230001229_0 : List ExtParaRef := [⟨"§ 3 a, stk. 1", "A20230001229", "1", 2⟩, ⟨"§ 3 a, stk. 4", "A20230001229", "1", 2⟩, ⟨"§ 13, stk. 3", "A20230001229", "8", 0⟩, ⟨"§ 13, stk. 4", "A20230001229", "8", 0⟩, ⟨"§ 13, stk. 7", "A20230001229", "8", 0⟩, ⟨"§ 13, stk. 8", "A20230001229", "8", 0⟩, ⟨"§ 13, stk. 9", "A20230001229", "8", 0⟩, ⟨"§ 13 h, stk. 4", "A20230001229", "18", 2⟩]
def expectedExtFaults_A20230001229_0 : List ParaFault := []
theorem ext_verified_A20230001229_0 : checkExtParaRefsTo DkLaw.D.A20230001229.law extRefs_A20230001229_0 = expectedExtFaults_A20230001229_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 13 d, stk. 1", "A20230027129", "12", 0⟩, ⟨"§ 13 d, stk. 3", "A20230027129", "12", 0⟩, ⟨"§ 13 e", "A20230027129", "12", 0⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20240001229", "2", 0⟩, ⟨"§ 5, stk. 3", "A20240001229", "12", 0⟩, ⟨"§ 5, stk. 3", "A20240001229", "13", 0⟩, ⟨"§ 5 b, stk. 3", "A20240001229", "2", 0⟩, ⟨"§ 5 b, stk. 5", "A20240001229", "2", 0⟩, ⟨"§ 5 b, stk. 7", "A20240001229", "2", 0⟩, ⟨"§ 5 b, stk. 9", "A20240001229", "2", 0⟩, ⟨"§ 24 a", "A20240001229", "2", 0⟩, ⟨"§ 26, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 26, stk. 2", "A20240001229", "14", 1⟩, ⟨"§ 26, stk. 3", "A20240001229", "12", 0⟩, ⟨"§ 26, stk. 3", "A20240001229", "13", 0⟩, ⟨"§ 27, stk. 5", "A20240001229", "12", 0⟩, ⟨"§ 27, stk. 5", "A20240001229", "13", 0⟩, ⟨"§ 27, stk. 5", "A20240001229", "2", 0⟩, ⟨"§ 29 d, stk. 3", "A20240001229", "2", 0⟩, ⟨"§ 29 e, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 29 e, stk. 2", "A20240001229", "12", 0⟩, ⟨"§ 30, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 31 a, stk. 3", "A20240001229", "2", 0⟩, ⟨"§ 31 b, stk. 1", "A20240001229", "5", 0⟩, ⟨"§ 31 b, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 32, stk. 5", "A20240001229", "12", 0⟩, ⟨"§ 32, stk. 16", "A20240001229", "2", 0⟩, ⟨"§ 35 o", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240046029", "43", 2⟩, ⟨"§ 2, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 2, stk. 1", "A20240046029", "65 c", 4⟩, ⟨"§ 2, stk. 8", "A20240046029", "65", 0⟩, ⟨"§ 2, stk. 8", "A20240046029", "65 a", 1⟩, ⟨"§ 2, stk. 8", "A20240046029", "65 d", 0⟩, ⟨"§ 2, stk. 8", "A20240046029", "65 b", 0⟩, ⟨"§ 2, stk. 8", "A20240046029", "65 c", 0⟩, ⟨"§ 2 e, stk. 2", "A20240046029", "65", 0⟩, ⟨"§ 29 b, stk. 4", "A20240046029", "67", 2⟩, ⟨"§ 29 b, stk. 5", "A20240046029", "67", 2⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 27, stk. 6", "A20240104029", "7", 1⟩, ⟨"§ 27, stk. 7", "A20240104029", "7", 1⟩, ⟨"§ 30, stk. 5", "A20240104029", "7", 1⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 13 b, stk. 1", "A20240124329", "30 a", 0⟩, ⟨"§ 13 j, stk. 3", "A20240124329", "52", 2⟩, ⟨"§ 13 j, stk. 3", "A20240124329", "52", 3⟩, ⟨"§ 13 j, stk. 3", "A20240124329", "52", 4⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 4 a, stk. 5", "A20250020729", "1", 0⟩, ⟨"§ 8 c, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 8 d, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 8 e, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 11 c, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 11 c, stk. 1", "A20250020729", "12", 0⟩, ⟨"§ 11 c, stk. 3", "A20250020729", "12", 0⟩, ⟨"§ 35, stk. 1", "A20250020729", "3", 2⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 1, stk. 1", "A20250026529", "3 a", 0⟩, ⟨"§ 3, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 3, stk. 1", "A20250026529", "3 a", 0⟩, ⟨"§ 13 i, stk. 1", "A20250026529", "1", 1⟩, ⟨"§ 13 i, stk. 1", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 33", "A20250033129", "216", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250044729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250044729", "14 d", 0⟩, ⟨"§ 5 b, stk. 6", "A20250044729", "12", 1⟩, ⟨"§ 5 b, stk. 6", "A20250044729", "14 e", 0⟩]
def expectedExtFaults_A20250044729_0 : List ParaFault := []
theorem ext_verified_A20250044729_0 : checkExtParaRefsTo DkLaw.D.A20250044729.law extRefs_A20250044729_0 = expectedExtFaults_A20250044729_0 := by decide +kernel

def extRefs_A20250047729_0 : List ExtParaRef := [⟨"§ 8 c, stk. 1", "A20250047729", "21", 4⟩, ⟨"§ 8 d, stk. 1", "A20250047729", "21", 4⟩, ⟨"§ 8 e, stk. 1", "A20250047729", "21", 4⟩, ⟨"§ 11 b, stk. 1", "A20250047729", "21", 4⟩, ⟨"§ 11 c, stk. 1", "A20250047729", "21", 4⟩, ⟨"§ 17, stk. 1", "A20250047729", "4", 1⟩, ⟨"§ 17, stk. 1", "A20250047729", "4", 2⟩, ⟨"§ 31, stk. 1", "A20250047729", "21", 4⟩]
def expectedExtFaults_A20250047729_0 : List ParaFault := []
theorem ext_verified_A20250047729_0 : checkExtParaRefsTo DkLaw.D.A20250047729.law extRefs_A20250047729_0 = expectedExtFaults_A20250047729_0 := by decide +kernel

def extRefs_A20250108929_0 : List ExtParaRef := [⟨"§ 31 a, stk. 10", "A20250108929", "23", 6⟩, ⟨"§ 32, stk. 11", "A20250108929", "29", 3⟩]
def expectedExtFaults_A20250108929_0 : List ParaFault := []
theorem ext_verified_A20250108929_0 : checkExtParaRefsTo DkLaw.D.A20250108929.law extRefs_A20250108929_0 = expectedExtFaults_A20250108929_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250117629", "4", 2⟩, ⟨"§ 1, stk. 7", "A20250117629", "4", 0⟩, ⟨"§ 2 c, stk. 8", "A20250117629", "31", 3⟩, ⟨"§ 2 c, stk. 8", "A20250117629", "31 a", 3⟩, ⟨"§ 8 b, stk. 1", "A20250117629", "4", 2⟩, ⟨"§ 8 b, stk. 2", "A20250117629", "4", 2⟩, ⟨"§ 11, stk. 4", "A20250117629", "4", 2⟩, ⟨"§ 12 a, stk. 1", "A20250117629", "31", 3⟩, ⟨"§ 12 a, stk. 1", "A20250117629", "31 a", 3⟩, ⟨"§ 12 a, stk. 2", "A20250117629", "8", 0⟩, ⟨"§ 12 a, stk. 2", "A20250117629", "24 a", 0⟩, ⟨"§ 12 a, stk. 4", "A20250117629", "4", 2⟩, ⟨"§ 12 c, stk. 1", "A20250117629", "4", 2⟩, ⟨"§ 12 c, stk. 4", "A20250117629", "8", 0⟩, ⟨"§ 13 f, stk. 4", "A20250117629", "4", 2⟩, ⟨"§ 31, stk. 6", "A20250117629", "4", 2⟩, ⟨"§ 31 a, stk. 3", "A20250117629", "4", 2⟩, ⟨"§ 31 a, stk. 8", "A20250117629", "4", 2⟩, ⟨"§ 31 c, stk. 7", "A20250117629", "4", 5⟩, ⟨"§ 33 a, stk. 2", "A20250117629", "4", 2⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250122229", "21", 0⟩, ⟨"§ 2 c, stk. 8", "A20250122229", "40", 0⟩, ⟨"§ 4 a, stk. 1", "A20250122229", "40", 0⟩, ⟨"§ 5 d, stk. 4", "A20250122229", "15", 2⟩, ⟨"§ 5 d, stk. 5", "A20250122229", "39", 0⟩, ⟨"§ 5 d, stk. 6", "A20250122229", "40", 0⟩, ⟨"§ 8 b, stk. 2", "A20250122229", "40", 0⟩, ⟨"§ 14, stk. 6", "A20250122229", "5", 2⟩, ⟨"§ 17 a, stk. 1", "A20250122229", "18", 0⟩, ⟨"§ 31, stk. 5", "A20250122229", "18", 0⟩, ⟨"§ 31 a, stk. 7", "A20250122229", "40", 0⟩, ⟨"§ 31 a, stk. 8", "A20250122229", "40", 0⟩, ⟨"§ 32, stk. 5", "A20250122229", "40 a", 0⟩, ⟨"§ 35 l, stk. 2", "A20250122229", "21", 0⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 32, stk. 5", "A20250122829", "30", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "16 c", 0⟩, ⟨"§ 1, stk. 1", "A20250150029", "16 a", 1⟩, ⟨"§ 1, stk. 1", "A20250150029", "16 a", 2⟩, ⟨"§ 1, stk. 7", "A20250150029", "16 c", 0⟩, ⟨"§ 1, stk. 8", "A20250150029", "16 c", 0⟩, ⟨"§ 2, stk. 1", "A20250150029", "16 a", 1⟩, ⟨"§ 2, stk. 1", "A20250150029", "16 a", 2⟩, ⟨"§ 2, stk. 3", "A20250150029", "2", 0⟩, ⟨"§ 2, stk. 5", "A20250150029", "2", 0⟩, ⟨"§ 2, stk. 6", "A20250150029", "2", 0⟩, ⟨"§ 2, stk. 8", "A20250150029", "5 h", 2⟩, ⟨"§ 2, stk. 8", "A20250150029", "2", 0⟩, ⟨"§ 2 c, stk. 11", "A20250150029", "16 a", 3⟩, ⟨"§ 2 d, stk. 2", "A20250150029", "2", 0⟩, ⟨"§ 2 d, stk. 3", "A20250150029", "2", 0⟩, ⟨"§ 2 d, stk. 4", "A20250150029", "2", 0⟩, ⟨"§ 2 d, stk. 5", "A20250150029", "2", 0⟩, ⟨"§ 2 e, stk. 1", "A20250150029", "16 a", 1⟩, ⟨"§ 2 e, stk. 1", "A20250150029", "16 a", 2⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 c", 0⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 a", 1⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 a", 2⟩, ⟨"§ 5, stk. 5", "A20250150029", "16 a", 3⟩, ⟨"§ 5 b, stk. 4", "A20250150029", "16 a", 0⟩, ⟨"§ 5 b, stk. 8", "A20250150029", "16 a", 0⟩, ⟨"§ 5 f, stk. 1", "A20250150029", "16 c", 0⟩, ⟨"§ 5 f, stk. 1", "A20250150029", "3", 1⟩, ⟨"§ 5 f, stk. 5", "A20250150029", "16 a", 3⟩, ⟨"§ 5 f, stk. 6", "A20250150029", "16 c", 0⟩, ⟨"§ 8, stk. 5", "A20250150029", "33", 1⟩, ⟨"§ 8, stk. 5", "A20250150029", "33", 2⟩, ⟨"§ 8 c, stk. 1", "A20250150029", "2", 0⟩, ⟨"§ 9, stk. 2", "A20250150029", "16 a", 4⟩, ⟨"§ 11, stk. 1", "A20250150029", "2", 1⟩, ⟨"§ 11 a, stk. 1", "A20250150029", "2", 0⟩, ⟨"§ 11 b, stk. 4", "A20250150029", "8", 3⟩, ⟨"§ 12, stk. 4", "A20250150029", "33 h", 1⟩, ⟨"§ 12 a, stk. 4", "A20250150029", "2", 0⟩, ⟨"§ 12 d, stk. 3", "A20250150029", "6", 0⟩, ⟨"§ 12 d, stk. 3", "A20250150029", "16 a", 0⟩, ⟨"§ 12 d, stk. 3", "A20250150029", "16 b", 0⟩, ⟨"§ 12 d, stk. 3", "A20250150029", "8", 3⟩, ⟨"§ 13 f, stk. 3", "A20250150029", "33", 1⟩, ⟨"§ 13 f, stk. 3", "A20250150029", "33", 2⟩, ⟨"§ 17 a, stk. 2", "A20250150029", "33 h", 0⟩, ⟨"§ 18, stk. 2", "A20250150029", "16 a", 1⟩, ⟨"§ 18, stk. 2", "A20250150029", "16 a", 2⟩, ⟨"§ 31, stk. 9", "A20250150029", "33", 0⟩, ⟨"§ 31 a, stk. 10", "A20250150029", "33 h", 1⟩, ⟨"§ 31 a, stk. 11", "A20250150029", "33 d", 0⟩, ⟨"§ 31 a, stk. 12", "A20250150029", "33 d", 0⟩, ⟨"§ 32, stk. 5", "A20250150029", "8", 3⟩, ⟨"§ 32, stk. 6", "A20250150029", "16 h", 6⟩, ⟨"§ 32, stk. 9", "A20250150029", "33 h", 0⟩, ⟨"§ 32, stk. 10", "A20250150029", "16 h", 0⟩, ⟨"§ 32, stk. 10", "A20250150029", "31", 0⟩, ⟨"§ 32, stk. 11", "A20250150029", "33", 1⟩, ⟨"§ 32, stk. 11", "A20250150029", "33", 7⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20250153929_0 : List ExtParaRef := [⟨"§ 17 a, stk. 3", "A20250153929", "2", 0⟩]
def expectedExtFaults_A20250153929_0 : List ParaFault := []
theorem ext_verified_A20250153929_0 : checkExtParaRefsTo DkLaw.D.A20250153929.law extRefs_A20250153929_0 = expectedExtFaults_A20250153929_0 := by decide +kernel

def extRefs_A20250154529_0 : List ExtParaRef := [⟨"§ 17 a, stk. 3", "A20250154529", "3", 0⟩]
def expectedExtFaults_A20250154529_0 : List ParaFault := []
theorem ext_verified_A20250154529_0 : checkExtParaRefsTo DkLaw.D.A20250154529.law extRefs_A20250154529_0 = expectedExtFaults_A20250154529_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260020729", "6", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 11 c, stk. 7", "A20260040229", "112", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "207", 0⟩, ⟨"§ 1, stk. 1", "A20260043229", "214", 0⟩, ⟨"§ 1, stk. 1", "A20260043229", "216", 0⟩, ⟨"§ 17 a, stk. 3", "A20260043229", "7", 1⟩, ⟨"§ 17 a, stk. 3", "A20260043229", "8", 1⟩, ⟨"§ 17 a, stk. 3", "A20260043229", "10", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 17 a, stk. 3", "A20260046329", "8", 0⟩, ⟨"§ 17 a, stk. 3", "A20260046329", "9", 0⟩, ⟨"§ 17 a, stk. 3", "A20260046329", "50", 0⟩, ⟨"§ 17 a, stk. 3", "A20260046329", "51", 0⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 17 a, stk. 3", "A20260046829", "6", 0⟩, ⟨"§ 17 a, stk. 3", "A20260046829", "10", 2⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "2", 1⟩, ⟨"§ 1, stk. 1", "A20260054429", "2", 4⟩, ⟨"§ 3, stk. 7", "A20260054429", "2", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260063929", "4 a", 0⟩, ⟨"§ 33", "A20260063929", "20", 0⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260084929", "19", 1⟩, ⟨"§ 2, stk. 1", "A20260084929", "4 a", 0⟩, ⟨"§ 2, stk. 1", "A20260084929", "4 b", 0⟩, ⟨"§ 2, stk. 1", "A20260084929", "4", 2⟩, ⟨"§ 2, stk. 8", "A20260084929", "4 a", 0⟩, ⟨"§ 2, stk. 8", "A20260084929", "4 b", 0⟩, ⟨"§ 2, stk. 8", "A20260084929", "4 c", 0⟩, ⟨"§ 2 c, stk. 8", "A20260084929", "5 a", 0⟩, ⟨"§ 2 c, stk. 8", "A20260084929", "9", 4⟩, ⟨"§ 2 c, stk. 8", "A20260084929", "43", 3⟩, ⟨"§ 3, stk. 1", "A20260084929", "19", 0⟩, ⟨"§ 3, stk. 4", "A20260084929", "35 c", 0⟩, ⟨"§ 3, stk. 4", "A20260084929", "35 f", 0⟩, ⟨"§ 5, stk. 5", "A20260084929", "38", 0⟩, ⟨"§ 5, stk. 5", "A20260084929", "39 a", 0⟩, ⟨"§ 5 f, stk. 1", "A20260084929", "21", 0⟩, ⟨"§ 5 f, stk. 1", "A20260084929", "22", 0⟩, ⟨"§ 5 f, stk. 1", "A20260084929", "19 b", 0⟩, ⟨"§ 5 f, stk. 1", "A20260084929", "19 c", 0⟩, ⟨"§ 5 f, stk. 6", "A20260084929", "22", 0⟩, ⟨"§ 5 f, stk. 6", "A20260084929", "21", 0⟩, ⟨"§ 5 f, stk. 7", "A20260084929", "33", 8⟩, ⟨"§ 11 b, stk. 6", "A20260084929", "34", 6⟩, ⟨"§ 12 a, stk. 1", "A20260084929", "9", 4⟩, ⟨"§ 12 a, stk. 1", "A20260084929", "43", 3⟩, ⟨"§ 13, stk. 1", "A20260084929", "4 a", 0⟩, ⟨"§ 13, stk. 1", "A20260084929", "4 b", 0⟩, ⟨"§ 13, stk. 1", "A20260084929", "19 a", 0⟩, ⟨"§ 13, stk. 1", "A20260084929", "4 c", 0⟩, ⟨"§ 13, stk. 1", "A20260084929", "17", 0⟩, ⟨"§ 13 g", "A20260084929", "27", 0⟩, ⟨"§ 17, stk. 3", "A20260084929", "19 a", 0⟩, ⟨"§ 31 d, stk. 6", "A20260084929", "4 a", 3⟩, ⟨"§ 31 d, stk. 6", "A20260084929", "4 b", 2⟩, ⟨"§ 32, stk. 1", "A20260084929", "19", 0⟩, ⟨"§ 32, stk. 1", "A20260084929", "19 a", 0⟩, ⟨"§ 33 a, stk. 2", "A20260084929", "4", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.A20260098429
