import DkLaw.Basic
import DkLaw.D.A20080047330
import DkLaw.D.A20150123829
import DkLaw.D.A20190013229
import DkLaw.D.A20210128429
import DkLaw.D.A20230001129
import DkLaw.D.A20230017929
import DkLaw.D.A20230151029
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029
import DkLaw.D.A20240124329
import DkLaw.D.A20250020729
import DkLaw.D.A20250037029
import DkLaw.D.A20250044729
import DkLaw.D.A20250105029
import DkLaw.D.A20250122229
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250150029
import DkLaw.D.A20260001329
import DkLaw.D.A20260043229
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250122829
open DkLaw

def extRefs_A20080047330_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20080047330", "14", 0⟩]
def expectedExtFaults_A20080047330_0 : List ParaFault := []
theorem ext_verified_A20080047330_0 : checkExtParaRefsTo DkLaw.D.A20080047330.law extRefs_A20080047330_0 = expectedExtFaults_A20080047330_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 34 a, stk. 3", "A20150123829", "3", 1⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20190013229", "8", 1⟩, ⟨"§ 22", "A20190013229", "4", 4⟩, ⟨"§ 22", "A20190013229", "4", 5⟩, ⟨"§ 27, stk. 1", "A20190013229", "4", 6⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 23", "A20210128429", "20", 0⟩, ⟨"§ 29, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 35 c, stk. 1", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230001129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20230001129", "13 a", 0⟩, ⟨"§ 5, stk. 1", "A20230001129", "12", 0⟩, ⟨"§ 5, stk. 1", "A20230001129", "12 a", 0⟩, ⟨"§ 5, stk. 1", "A20230001129", "12 c", 0⟩, ⟨"§ 5, stk. 1", "A20230001129", "12 b", 0⟩, ⟨"§ 25, stk. 1", "A20230001129", "36", 1⟩, ⟨"§ 47, stk. 1", "A20230001129", "13 a", 0⟩]
def expectedExtFaults_A20230001129_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20230001129 § 12 c", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20230001129 § 12 b", "missing_para"⟩]
theorem ext_verified_A20230001129_0 : checkExtParaRefsTo DkLaw.D.A20230001129.law extRefs_A20230001129_0 = expectedExtFaults_A20230001129_0 := by decide +kernel

def extRefs_A20230017929_0 : List ExtParaRef := [⟨"§ 1", "A20230017929", "18", 3⟩, ⟨"§ 1", "A20230017929", "19", 0⟩]
def expectedExtFaults_A20230017929_0 : List ParaFault := []
theorem ext_verified_A20230017929_0 : checkExtParaRefsTo DkLaw.D.A20230017929.law extRefs_A20230017929_0 = expectedExtFaults_A20230017929_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 33, stk. 1", "A20230151029", "87 b", 2⟩, ⟨"§ 33, stk. 1", "A20230151029", "88 a", 2⟩, ⟨"§ 33, stk. 7", "A20230151029", "87", 0⟩, ⟨"§ 33, stk. 7", "A20230151029", "88", 0⟩, ⟨"§ 33, stk. 8", "A20230151029", "5", 0⟩, ⟨"§ 33, stk. 8", "A20230151029", "6", 0⟩, ⟨"§ 33 a, stk. 1", "A20230151029", "3", 1⟩, ⟨"§ 33 a, stk. 1", "A20230151029", "4", 1⟩, ⟨"§ 33 a, stk. 2", "A20230151029", "3", 1⟩, ⟨"§ 33 a, stk. 2", "A20230151029", "4", 1⟩, ⟨"§ 33 a, stk. 4", "A20230151029", "3", 1⟩, ⟨"§ 33 a, stk. 4", "A20230151029", "4", 1⟩, ⟨"§ 33 b, stk. 1", "A20230151029", "87", 0⟩, ⟨"§ 33 b, stk. 1", "A20230151029", "88", 0⟩, ⟨"§ 35 a, stk. 5", "A20230151029", "5", 0⟩, ⟨"§ 35 a, stk. 5", "A20230151029", "6", 0⟩, ⟨"§ 35 h, stk. 5", "A20230151029", "55", 0⟩, ⟨"§ 55, stk. 4", "A20230151029", "48", 1⟩, ⟨"§ 55, stk. 4", "A20230151029", "48", 2⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240001229", "32", 0⟩, ⟨"§ 5, stk. 1", "A20240001229", "34", 3⟩, ⟨"§ 5, stk. 1", "A20240001229", "34", 4⟩, ⟨"§ 5, stk. 1", "A20240001229", "34", 5⟩, ⟨"§ 5, stk. 1", "A20240001229", "35", 2⟩, ⟨"§ 5, stk. 1", "A20240001229", "35", 3⟩, ⟨"§ 5, stk. 1", "A20240001229", "29", 4⟩, ⟨"§ 5, stk. 1", "A20240001229", "30", 0⟩, ⟨"§ 5, stk. 1", "A20240001229", "34", 2⟩, ⟨"§ 17, stk. 2", "A20240001229", "4", 1⟩, ⟨"§ 18", "A20240001229", "5", 0⟩, ⟨"§ 20, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 20, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 25, stk. 4", "A20240001229", "65", 0⟩, ⟨"§ 26, stk. 4", "A20240001229", "2", 0⟩, ⟨"§ 26, stk. 5", "A20240001229", "13", 0⟩, ⟨"§ 30, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 34 b", "A20240001229", "89", 0⟩, ⟨"§ 61, stk. 3", "A20240001229", "86", 4⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240046029", "33 d", 0⟩, ⟨"§ 27, stk. 1", "A20240046029", "4", 0⟩, ⟨"§ 51, stk. 2", "A20240046029", "61", 3⟩, ⟨"§ 57, stk. 2", "A20240046029", "62", 3⟩, ⟨"§ 57, stk. 3", "A20240046029", "62", 3⟩, ⟨"§ 57, stk. 5", "A20240046029", "62", 3⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240104029", "5", 2⟩, ⟨"§ 57, stk. 4", "A20240104029", "15 b", 1⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := [⟨"§ 57, stk. 4", "A20240104029 § 15 b", "repealed_para"⟩]
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 17, stk. 5", "A20240124329", "25 b", 2⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20250020729", "1", 0⟩, ⟨"§ 17, stk. 2", "A20250020729", "15", 2⟩, ⟨"§ 17, stk. 2", "A20250020729", "15", 3⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250037029", "9", 4⟩, ⟨"§ 7, stk. 1", "A20250037029", "4", 6⟩, ⟨"§ 7, stk. 1", "A20250037029", "5", 7⟩, ⟨"§ 7, stk. 1", "A20250037029", "10", 0⟩, ⟨"§ 7, stk. 1", "A20250037029", "7 b", 0⟩, ⟨"§ 19, stk. 5", "A20250037029", "1", 0⟩, ⟨"§ 19, stk. 5", "A20250037029", "3", 0⟩, ⟨"§ 19, stk. 5", "A20250037029", "10", 0⟩, ⟨"§ 20 e, stk. 1", "A20250037029", "9", 0⟩, ⟨"§ 20 e, stk. 1", "A20250037029", "9 a", 0⟩, ⟨"§ 20 e, stk. 1", "A20250037029", "10", 0⟩, ⟨"§ 20 e, stk. 1", "A20250037029", "1", 0⟩, ⟨"§ 20 e, stk. 1", "A20250037029", "3", 0⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250044729_0 : List ExtParaRef := [⟨"§ 26, stk. 8", "A20250044729", "15 a", 1⟩, ⟨"§ 26, stk. 8", "A20250044729", "15 c", 1⟩]
def expectedExtFaults_A20250044729_0 : List ParaFault := []
theorem ext_verified_A20250044729_0 : checkExtParaRefsTo DkLaw.D.A20250044729.law extRefs_A20250044729_0 = expectedExtFaults_A20250044729_0 := by decide +kernel

def extRefs_A20250105029_0 : List ExtParaRef := [⟨"§ 19, stk. 5", "A20250105029", "1", 0⟩, ⟨"§ 19, stk. 5", "A20250105029", "3 c", 0⟩, ⟨"§ 19, stk. 5", "A20250105029", "8", 0⟩, ⟨"§ 20 e, stk. 1", "A20250105029", "1", 0⟩, ⟨"§ 20 e, stk. 1", "A20250105029", "3 c", 0⟩, ⟨"§ 20 e, stk. 1", "A20250105029", "8", 0⟩]
def expectedExtFaults_A20250105029_0 : List ParaFault := [⟨"§ 19, stk. 5", "A20250105029 § 8", "repealed_para"⟩, ⟨"§ 20 e, stk. 1", "A20250105029 § 8", "repealed_para"⟩]
theorem ext_verified_A20250105029_0 : checkExtParaRefsTo DkLaw.D.A20250105029.law extRefs_A20250105029_0 = expectedExtFaults_A20250105029_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 22", "A20250122229", "45", 1⟩, ⟨"§ 22", "A20250122229", "45", 2⟩, ⟨"§ 27, stk. 1", "A20250122229", "45", 3⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 17, stk. 1", "A20250129429", "152 a", 0⟩, ⟨"§ 17, stk. 1", "A20250129429", "152 c", 0⟩, ⟨"§ 17, stk. 1", "A20250129429", "152 f", 0⟩, ⟨"§ 60, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 47, stk. 1", "A20250129829", "343", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 22", "A20250150029", "2", 0⟩, ⟨"§ 27, stk. 1", "A20250150029", "12 b", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20260001329", "25", 0⟩, ⟨"§ 62, stk. 10", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 25, stk. 4", "A20260043229", "245", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 22", "A20260084929", "4", 0⟩, ⟨"§ 26, stk. 8", "A20260084929", "36", 6⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20260098429", "1", 1⟩, ⟨"§ 17, stk. 2", "A20260098429", "2", 1⟩, ⟨"§ 17, stk. 2", "A20260098429", "17 a", 0⟩, ⟨"§ 26, stk. 4", "A20260098429", "13", 4⟩, ⟨"§ 26, stk. 4", "A20260098429", "13", 5⟩, ⟨"§ 26, stk. 4", "A20260098429", "13", 6⟩, ⟨"§ 26, stk. 4", "A20260098429", "13", 7⟩, ⟨"§ 26, stk. 4", "A20260098429", "13", 8⟩, ⟨"§ 26, stk. 4", "A20260098429", "13", 9⟩, ⟨"§ 26, stk. 4", "A20260098429", "13", 10⟩, ⟨"§ 26, stk. 7", "A20260098429", "13 j", 0⟩, ⟨"§ 27, stk. 4", "A20260098429", "13 j", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250122829
