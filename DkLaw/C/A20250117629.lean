import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A20190042629
import DkLaw.D.A20210128429
import DkLaw.D.A20230001129
import DkLaw.D.A20230001229
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.A20250020729
import DkLaw.D.A20250105929
import DkLaw.D.A20250150029
import DkLaw.D.A20260043229
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250117629
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A19220014930", "4", 0⟩, ⟨"§ 1, stk. 3", "A19220014930", "5 a", 0⟩, ⟨"§ 17", "A19220014930", "6 a", 0⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := [⟨"§ 1, stk. 3", "A19220014930 § 5 a", "missing_para"⟩, ⟨"§ 17", "A19220014930 § 6 a", "missing_para"⟩]
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 22, stk. 4", "A20190042629", "96", 5⟩, ⟨"§ 42, stk. 11", "A20190042629", "1", 3⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 38 a, stk. 3", "A20210128429", "8 a", 0⟩, ⟨"§ 38 a, stk. 4", "A20210128429", "8 a", 0⟩, ⟨"§ 38 b, stk. 1", "A20210128429", "8 a", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230001129_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20230001129", "22", 0⟩, ⟨"§ 34", "A20230001129", "12 a", 0⟩]
def expectedExtFaults_A20230001129_0 : List ParaFault := []
theorem ext_verified_A20230001129_0 : checkExtParaRefsTo DkLaw.D.A20230001129.law extRefs_A20230001129_0 = expectedExtFaults_A20230001129_0 := by decide +kernel

def extRefs_A20230001229_0 : List ExtParaRef := [⟨"§ 8", "A20230001229", "6", 0⟩, ⟨"§ 8", "A20230001229", "7", 0⟩]
def expectedExtFaults_A20230001229_0 : List ParaFault := []
theorem ext_verified_A20230001229_0 : checkExtParaRefsTo DkLaw.D.A20230001229.law extRefs_A20230001229_0 = expectedExtFaults_A20230001229_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20240001229", "10", 0⟩, ⟨"§ 15, stk. 1", "A20240001229", "11", 0⟩, ⟨"§ 15, stk. 1", "A20240001229", "13", 0⟩, ⟨"§ 15, stk. 3", "A20240001229", "10", 0⟩, ⟨"§ 15, stk. 3", "A20240001229", "11", 0⟩, ⟨"§ 15, stk. 3", "A20240001229", "13", 0⟩, ⟨"§ 15, stk. 4", "A20240001229", "10", 0⟩, ⟨"§ 15, stk. 4", "A20240001229", "11", 0⟩, ⟨"§ 15, stk. 4", "A20240001229", "13", 0⟩, ⟨"§ 26 a, stk. 1", "A20240001229", "29", 0⟩, ⟨"§ 26 a, stk. 1", "A20240001229", "35", 0⟩, ⟨"§ 26 a, stk. 2", "A20240001229", "32", 0⟩, ⟨"§ 26 a, stk. 2", "A20240001229", "33", 0⟩, ⟨"§ 26 a, stk. 2", "A20240001229", "34", 3⟩, ⟨"§ 26 a, stk. 2", "A20240001229", "34", 4⟩, ⟨"§ 26 a, stk. 2", "A20240001229", "34", 5⟩, ⟨"§ 26 a, stk. 2", "A20240001229", "35", 2⟩, ⟨"§ 26 a, stk. 2", "A20240001229", "35", 3⟩, ⟨"§ 38, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 38, stk. 2", "A20240001229", "14", 1⟩, ⟨"§ 38, stk. 4", "A20240001229", "2", 0⟩, ⟨"§ 38, stk. 5", "A20240001229", "10", 0⟩, ⟨"§ 38, stk. 5", "A20240001229", "11", 0⟩, ⟨"§ 38, stk. 5", "A20240001229", "13", 0⟩, ⟨"§ 38 a, stk. 8", "A20240001229", "2", 0⟩, ⟨"§ 38 a, stk. 8", "A20240001229", "10", 2⟩, ⟨"§ 38 a, stk. 8", "A20240001229", "11", 0⟩, ⟨"§ 38 a, stk. 8", "A20240001229", "13", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 32, stk. 2", "A20240046029", "4", 0⟩, ⟨"§ 32, stk. 3", "A20240046029", "4", 0⟩, ⟨"§ 36, stk. 1", "A20240046029", "9", 0⟩, ⟨"§ 37, stk. 3", "A20240046029", "1", 0⟩, ⟨"§ 37, stk. 3", "A20240046029", "2", 0⟩, ⟨"§ 37, stk. 3", "A20240046029", "33 c", 0⟩, ⟨"§ 38, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 38, stk. 4", "A20240046029", "63", 0⟩, ⟨"§ 38 a, stk. 9", "A20240046029", "63", 0⟩, ⟨"§ 42, stk. 11", "A20240046029", "2", 1⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 35", "A20240124329", "12", 1⟩, ⟨"§ 35", "A20240124329", "15 c", 0⟩, ⟨"§ 35", "A20240124329", "15 d", 0⟩, ⟨"§ 35", "A20240124329", "53 a", 0⟩, ⟨"§ 35", "A20240124329", "53 b", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20250020729", "1", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20250105929", "19", 0⟩, ⟨"§ 15, stk. 2", "A20250105929", "20", 0⟩, ⟨"§ 15, stk. 4", "A20250105929", "18", 0⟩, ⟨"§ 22 a, stk. 3", "A20250105929", "13", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250150029", "16 a", 0⟩, ⟨"§ 1, stk. 2", "A20250150029", "16 b", 0⟩, ⟨"§ 1, stk. 2", "A20250150029", "2", 0⟩, ⟨"§ 6, stk. 2", "A20250150029", "2", 0⟩, ⟨"§ 21, stk. 2", "A20250150029", "16 e", 0⟩, ⟨"§ 30, stk. 3", "A20250150029", "7 p", 0⟩, ⟨"§ 30, stk. 3", "A20250150029", "28", 0⟩, ⟨"§ 30, stk. 4", "A20250150029", "7 p", 0⟩, ⟨"§ 30, stk. 4", "A20250150029", "28", 0⟩, ⟨"§ 30, stk. 4", "A20250150029", "29", 0⟩, ⟨"§ 34 a, stk. 1", "A20250150029", "16 c", 0⟩, ⟨"§ 34 a, stk. 3", "A20250150029", "16 c", 0⟩, ⟨"§ 37, stk. 6", "A20250150029", "28", 4⟩, ⟨"§ 37, stk. 6", "A20250150029", "28", 5⟩, ⟨"§ 38 a, stk. 3", "A20250150029", "33", 1⟩, ⟨"§ 41, stk. 6", "A20250150029", "4", 0⟩, ⟨"§ 41, stk. 6", "A20250150029", "2", 0⟩, ⟨"§ 41, stk. 7", "A20250150029", "4", 0⟩, ⟨"§ 41, stk. 7", "A20250150029", "2", 0⟩, ⟨"§ 41, stk. 8", "A20250150029", "4", 0⟩, ⟨"§ 41, stk. 8", "A20250150029", "2", 0⟩, ⟨"§ 41, stk. 16", "A20250150029", "4", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 25, stk. 5", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260084929", "4", 2⟩, ⟨"§ 14, stk. 1", "A20260084929", "22", 0⟩, ⟨"§ 14, stk. 2", "A20260084929", "4", 0⟩, ⟨"§ 21, stk. 2", "A20260084929", "4", 2⟩, ⟨"§ 23", "A20260084929", "22", 0⟩, ⟨"§ 30, stk. 4", "A20260084929", "4", 0⟩, ⟨"§ 31, stk. 1", "A20260084929", "4 a", 0⟩, ⟨"§ 31, stk. 1", "A20260084929", "4 c", 0⟩, ⟨"§ 31, stk. 1", "A20260084929", "23", 5⟩, ⟨"§ 31, stk. 4", "A20260084929", "4 a", 0⟩, ⟨"§ 31, stk. 4", "A20260084929", "4 c", 0⟩, ⟨"§ 31 a, stk. 1", "A20260084929", "9", 0⟩, ⟨"§ 31 a, stk. 2", "A20260084929", "9", 1⟩, ⟨"§ 31 a, stk. 2", "A20260084929", "9", 0⟩, ⟨"§ 31 a, stk. 2", "A20260084929", "43", 3⟩, ⟨"§ 31 a, stk. 3", "A20260084929", "9", 1⟩, ⟨"§ 31 a, stk. 3", "A20260084929", "9", 0⟩, ⟨"§ 31 a, stk. 3", "A20260084929", "43", 3⟩, ⟨"§ 32, stk. 1", "A20260084929", "17", 0⟩, ⟨"§ 32, stk. 3", "A20260084929", "13 a", 0⟩, ⟨"§ 34 a, stk. 1", "A20260084929", "19", 0⟩, ⟨"§ 34 a, stk. 1", "A20260084929", "33", 6⟩, ⟨"§ 34 a, stk. 2", "A20260084929", "19", 0⟩, ⟨"§ 34 a, stk. 2", "A20260084929", "33", 7⟩, ⟨"§ 34 a, stk. 3", "A20260084929", "33", 8⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260098429", "31", 0⟩, ⟨"§ 4, stk. 1", "A20260098429", "31 a", 0⟩, ⟨"§ 8", "A20260098429", "31", 0⟩, ⟨"§ 8", "A20260098429", "31 a", 0⟩, ⟨"§ 8", "A20260098429", "4", 1⟩, ⟨"§ 22, stk. 3", "A20260098429", "1", 0⟩, ⟨"§ 22, stk. 3", "A20260098429", "2", 0⟩, ⟨"§ 31, stk. 1", "A20260098429", "13", 4⟩, ⟨"§ 31, stk. 1", "A20260098429", "13", 5⟩, ⟨"§ 31, stk. 1", "A20260098429", "13", 6⟩, ⟨"§ 31, stk. 1", "A20260098429", "13", 7⟩, ⟨"§ 31, stk. 1", "A20260098429", "13", 8⟩, ⟨"§ 31, stk. 1", "A20260098429", "13", 9⟩, ⟨"§ 34 a, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 34 a, stk. 2", "A20260098429", "1", 1⟩, ⟨"§ 34 a, stk. 3", "A20260098429", "1", 1⟩, ⟨"§ 36, stk. 1", "A20260098429", "4 a", 0⟩, ⟨"§ 41, stk. 14", "A20260098429", "2", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250117629
