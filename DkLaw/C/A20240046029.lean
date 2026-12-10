import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A19530016930
import DkLaw.D.A19840013130
import DkLaw.D.A20120011830
import DkLaw.D.A20140128430
import DkLaw.D.A20150123829
import DkLaw.D.A20190013229
import DkLaw.D.A20190042629
import DkLaw.D.A20200012129
import DkLaw.D.A20210128429
import DkLaw.D.A20210183629
import DkLaw.D.A20230001129
import DkLaw.D.A20230067830
import DkLaw.D.A20230118129
import DkLaw.D.A20240001229
import DkLaw.D.A20240104029
import DkLaw.D.A20240124329
import DkLaw.D.A20240124429
import DkLaw.D.A20250020729
import DkLaw.D.A20250047729
import DkLaw.D.A20250104629
import DkLaw.D.A20250105429
import DkLaw.D.A20250105929
import DkLaw.D.A20250117629
import DkLaw.D.A20250122229
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029
import DkLaw.D.A20260001329
import DkLaw.D.A20260002429
import DkLaw.D.A20260038129
import DkLaw.D.A20260064229
import DkLaw.D.A20260065829
import DkLaw.D.A20260079329
import DkLaw.D.A20260084929
import DkLaw.D.A20260094029
import DkLaw.D.A20260095329
import DkLaw.D.A20260097029
import DkLaw.D.A20260098429

namespace DkLaw.C.A20240046029
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 5 a, stk. 1", "A19220014930", "6", 0⟩, ⟨"§ 33 d, stk. 1", "A19220014930", "4", 0⟩, ⟨"§ 49 a, stk. 2", "A19220014930", "4", 0⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := []
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A19530016930", "11", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A19840013130_0 : List ExtParaRef := [⟨"§ 56, stk. 1", "A19840013130", "2", 2⟩]
def expectedExtFaults_A19840013130_0 : List ParaFault := []
theorem ext_verified_A19840013130_0 : checkExtParaRefsTo DkLaw.D.A19840013130.law extRefs_A19840013130_0 = expectedExtFaults_A19840013130_0 := by decide +kernel

def extRefs_A20120011830_0 : List ExtParaRef := [⟨"§ 73 e, stk. 8", "A20120011830", "11", 0⟩]
def expectedExtFaults_A20120011830_0 : List ParaFault := []
theorem ext_verified_A20120011830_0 : checkExtParaRefsTo DkLaw.D.A20120011830.law extRefs_A20120011830_0 = expectedExtFaults_A20120011830_0 := by decide +kernel

def extRefs_A20140128430_0 : List ExtParaRef := [⟨"§ 43, stk. 1", "A20140128430", "3", 0⟩, ⟨"§ 49 a, stk. 3", "A20140128430", "3", 0⟩]
def expectedExtFaults_A20140128430_0 : List ParaFault := []
theorem ext_verified_A20140128430_0 : checkExtParaRefsTo DkLaw.D.A20140128430.law extRefs_A20140128430_0 = expectedExtFaults_A20140128430_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 67 a", "A20150123829", "3", 1⟩, ⟨"§ 67 a", "A20150123829", "65", 0⟩, ⟨"§ 67 a", "A20150123829", "65 d", 0⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := [⟨"§ 67 a", "A20150123829 § 65", "missing_para"⟩, ⟨"§ 67 a", "A20150123829 § 65 d", "missing_para"⟩]
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 33 c, stk. 2", "A20190013229", "5", 4⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190042629", "1", 3⟩, ⟨"§ 23, stk. 1", "A20190042629", "89", 6⟩, ⟨"§ 23, stk. 1", "A20190042629", "89", 7⟩, ⟨"§ 23, stk. 3", "A20190042629", "89", 4⟩, ⟨"§ 23, stk. 3", "A20190042629", "89", 10⟩, ⟨"§ 48 e, stk. 1", "A20190042629", "1", 0⟩, ⟨"§ 61, stk. 7", "A20190042629", "58", 0⟩, ⟨"§ 73 e, stk. 8", "A20190042629", "51", 0⟩, ⟨"§ 73 e, stk. 8", "A20190042629", "65", 0⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 49 a, stk. 2", "A20200012129", "2", 2⟩, ⟨"§ 49 b, stk. 3", "A20200012129", "1", 0⟩, ⟨"§ 60, stk. 1", "A20200012129", "6", 0⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 5 c, stk. 2", "A20210128429", "13", 2⟩, ⟨"§ 5 c, stk. 2", "A20210128429", "13", 4⟩, ⟨"§ 24 a", "A20210128429", "4", 0⟩, ⟨"§ 25 a, stk. 1", "A20210128429", "2", 0⟩, ⟨"§ 25 a, stk. 1", "A20210128429", "4", 0⟩, ⟨"§ 25 a, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 48, stk. 5", "A20210128429", "9", 0⟩, ⟨"§ 48, stk. 5", "A20210128429", "10", 0⟩, ⟨"§ 48, stk. 5", "A20210128429", "12", 0⟩, ⟨"§ 48 e, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 48 f, stk. 4", "A20210128429", "7", 5⟩, ⟨"§ 48 f, stk. 5", "A20210128429", "13", 1⟩, ⟨"§ 48 f, stk. 5", "A20210128429", "13", 3⟩, ⟨"§ 48 f, stk. 5", "A20210128429", "13", 2⟩, ⟨"§ 48 f, stk. 5", "A20210128429", "13", 4⟩, ⟨"§ 60, stk. 1", "A20210128429", "8 a", 5⟩, ⟨"§ 61, stk. 8", "A20210128429", "20", 0⟩, ⟨"§ 67, stk. 1", "A20210128429", "8 a", 1⟩, ⟨"§ 67, stk. 5", "A20210128429", "8 a", 1⟩, ⟨"§ 94, stk. 2", "A20210128429", "6", 0⟩, ⟨"§ 94, stk. 2", "A20210128429", "9", 0⟩, ⟨"§ 95, stk. 3", "A20210128429", "6", 0⟩, ⟨"§ 95, stk. 3", "A20210128429", "9", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 5 c, stk. 2", "A20210183629", "13", 0⟩, ⟨"§ 25 a, stk. 1", "A20210183629", "2", 3⟩, ⟨"§ 25 a, stk. 2", "A20210183629", "7", 0⟩, ⟨"§ 26 a, stk. 5", "A20210183629", "2", 3⟩, ⟨"§ 26 a, stk. 5", "A20210183629", "8", 1⟩, ⟨"§ 26 a, stk. 5", "A20210183629", "8", 2⟩, ⟨"§ 33 c, stk. 5", "A20210183629", "2", 3⟩, ⟨"§ 33 c, stk. 5", "A20210183629", "8", 1⟩, ⟨"§ 33 c, stk. 5", "A20210183629", "8", 2⟩, ⟨"§ 33 c, stk. 6", "A20210183629", "22 a", 6⟩, ⟨"§ 33 c, stk. 6", "A20210183629", "22 a", 7⟩, ⟨"§ 51 a, stk. 2", "A20210183629", "10", 2⟩, ⟨"§ 51 a, stk. 2", "A20210183629", "10", 3⟩, ⟨"§ 51 a, stk. 2", "A20210183629", "13", 1⟩, ⟨"§ 60, stk. 1", "A20210183629", "10", 3⟩, ⟨"§ 60, stk. 1", "A20210183629", "13", 1⟩, ⟨"§ 60, stk. 1", "A20210183629", "22 b", 5⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20230001129_0 : List ExtParaRef := [⟨"§ 33 c, stk. 1", "A20230001129", "22", 1⟩]
def expectedExtFaults_A20230001129_0 : List ParaFault := []
theorem ext_verified_A20230001129_0 : checkExtParaRefsTo DkLaw.D.A20230001129.law extRefs_A20230001129_0 = expectedExtFaults_A20230001129_0 := by decide +kernel

def extRefs_A20230067830_0 : List ExtParaRef := [⟨"§ 40", "A20230067830", "31", 1⟩, ⟨"§ 41, stk. 1", "A20230067830", "31", 1⟩, ⟨"§ 52, stk. 3", "A20230067830", "31", 1⟩, ⟨"§ 61, stk. 9", "A20230067830", "31", 1⟩, ⟨"§ 61, stk. 9", "A20230067830", "59", 4⟩, ⟨"§ 64, stk. 1", "A20230067830", "31", 1⟩]
def expectedExtFaults_A20230067830_0 : List ParaFault := []
theorem ext_verified_A20230067830_0 : checkExtParaRefsTo DkLaw.D.A20230067830.law extRefs_A20230067830_0 = expectedExtFaults_A20230067830_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230118129", "9", 1⟩, ⟨"§ 44", "A20230118129", "11 a", 0⟩, ⟨"§ 44", "A20230118129", "11 b", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 5 d, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 5 d, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 26 a, stk. 6", "A20240001229", "2", 0⟩, ⟨"§ 33 c, stk. 7", "A20240001229", "2", 0⟩, ⟨"§ 61, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 73 b, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 73 b, stk. 2", "A20240001229", "4", 4⟩, ⟨"§ 73 b, stk. 2", "A20240001229", "14", 1⟩, ⟨"§ 73 b, stk. 3", "A20240001229", "11", 0⟩, ⟨"§ 73 b, stk. 3", "A20240001229", "13", 0⟩, ⟨"§ 73 c, stk. 6", "A20240001229", "2", 0⟩, ⟨"§ 73 c, stk. 6", "A20240001229", "11", 0⟩, ⟨"§ 73 c, stk. 6", "A20240001229", "13", 0⟩, ⟨"§ 73 e, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 73 e, stk. 2", "A20240001229", "14", 1⟩, ⟨"§ 73 e, stk. 6", "A20240001229", "2", 0⟩, ⟨"§ 73 e, stk. 7", "A20240001229", "10", 0⟩, ⟨"§ 73 e, stk. 7", "A20240001229", "11", 0⟩, ⟨"§ 73 e, stk. 7", "A20240001229", "13", 0⟩, ⟨"§ 99, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 99, stk. 3", "A20240001229", "10", 0⟩, ⟨"§ 99, stk. 3", "A20240001229", "11", 0⟩, ⟨"§ 99, stk. 3", "A20240001229", "13", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := [⟨"§ 73 b, stk. 2", "A20240001229 § 4, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 56, stk. 2", "A20240104029", "2", 6⟩, ⟨"§ 59, stk. 1", "A20240104029", "7", 2⟩, ⟨"§ 61, stk. 2", "A20240104029", "7", 2⟩, ⟨"§ 62, stk. 2", "A20240104029", "7", 2⟩, ⟨"§ 62, stk. 3", "A20240104029", "7", 2⟩, ⟨"§ 62 a, stk. 1", "A20240104029", "7", 2⟩, ⟨"§ 62 a, stk. 2", "A20240104029", "7", 2⟩, ⟨"§ 62 a, stk. 3", "A20240104029", "7", 2⟩, ⟨"§ 63", "A20240104029", "7", 2⟩, ⟨"§ 69 b, stk. 1", "A20240104029", "7", 2⟩, ⟨"§ 89, stk. 1", "A20240104029", "7", 2⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240124329", "49", 0⟩, ⟨"§ 2, stk. 1", "A20240124329", "20", 1⟩, ⟨"§ 2, stk. 1", "A20240124329", "20", 2⟩, ⟨"§ 2, stk. 1", "A20240124329", "46", 1⟩, ⟨"§ 2, stk. 1", "A20240124329", "49 a", 3⟩, ⟨"§ 2, stk. 1", "A20240124329", "49 a", 5⟩, ⟨"§ 2, stk. 1", "A20240124329", "49 b", 3⟩, ⟨"§ 2, stk. 1", "A20240124329", "49 b", 5⟩, ⟨"§ 2, stk. 1", "A20240124329", "53 a", 5⟩, ⟨"§ 2, stk. 9", "A20240124329", "49", 0⟩, ⟨"§ 43, stk. 1", "A20240124329", "56", 3⟩, ⟨"§ 43, stk. 1", "A20240124329", "56", 5⟩, ⟨"§ 44", "A20240124329", "15 c", 0⟩, ⟨"§ 46, stk. 1", "A20240124329", "10 a", 0⟩, ⟨"§ 46, stk. 1", "A20240124329", "12 a", 0⟩, ⟨"§ 46, stk. 1", "A20240124329", "29 a", 0⟩, ⟨"§ 46, stk. 6", "A20240124329", "10 a", 0⟩, ⟨"§ 46, stk. 6", "A20240124329", "29 a", 0⟩, ⟨"§ 46, stk. 6", "A20240124329", "12 a", 0⟩, ⟨"§ 49 a, stk. 2", "A20240124329", "14 b", 1⟩, ⟨"§ 49 a, stk. 3", "A20240124329", "19", 0⟩, ⟨"§ 49 a, stk. 3", "A20240124329", "19", 4⟩, ⟨"§ 49 a, stk. 3", "A20240124329", "52", 0⟩, ⟨"§ 49 d, stk. 1", "A20240124329", "21 a", 1⟩, ⟨"§ 49 d, stk. 1", "A20240124329", "21 a", 2⟩, ⟨"§ 55, stk. 1", "A20240124329", "25 a", 5⟩, ⟨"§ 55, stk. 1", "A20240124329", "25 a", 6⟩, ⟨"§ 55, stk. 1", "A20240124329", "25 a", 7⟩, ⟨"§ 55, stk. 1", "A20240124329", "25 a", 8⟩, ⟨"§ 55, stk. 1", "A20240124329", "25 a", 9⟩, ⟨"§ 60, stk. 1", "A20240124329", "25 a", 5⟩, ⟨"§ 60, stk. 1", "A20240124329", "25 a", 6⟩, ⟨"§ 60, stk. 1", "A20240124329", "25 a", 7⟩, ⟨"§ 60, stk. 1", "A20240124329", "25 a", 8⟩, ⟨"§ 60, stk. 1", "A20240124329", "25 a", 9⟩, ⟨"§ 61, stk. 1", "A20240124329", "25 a", 5⟩, ⟨"§ 61, stk. 1", "A20240124329", "25 a", 6⟩, ⟨"§ 61, stk. 1", "A20240124329", "25 a", 7⟩, ⟨"§ 61, stk. 1", "A20240124329", "25 a", 8⟩, ⟨"§ 61, stk. 1", "A20240124329", "25 a", 9⟩, ⟨"§ 62, stk. 1", "A20240124329", "25 a", 5⟩, ⟨"§ 62, stk. 1", "A20240124329", "25 a", 6⟩, ⟨"§ 62, stk. 1", "A20240124329", "25 a", 7⟩, ⟨"§ 62, stk. 1", "A20240124329", "25 a", 8⟩, ⟨"§ 62, stk. 1", "A20240124329", "25 a", 9⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 49 e", "A20240124429", "8 b", 0⟩, ⟨"§ 49 e", "A20240124429", "8 a", 2⟩, ⟨"§ 83, stk. 3", "A20240124429", "2", 1⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 48 e, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 67, stk. 2", "A20250020729", "65", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := [⟨"§ 67, stk. 2", "A20250020729 § 65", "missing_para"⟩]
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250047729_0 : List ExtParaRef := [⟨"§ 5 b, stk. 2", "A20250047729", "21", 2⟩]
def expectedExtFaults_A20250047729_0 : List ParaFault := []
theorem ext_verified_A20250047729_0 : checkExtParaRefsTo DkLaw.D.A20250047729.law extRefs_A20250047729_0 = expectedExtFaults_A20250047729_0 := by decide +kernel

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250104629", "11", 1⟩, ⟨"§ 2, stk. 1", "A20250104629", "11", 2⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 57", "A20250105429", "2", 0⟩, ⟨"§ 57", "A20250105429", "4", 0⟩, ⟨"§ 86 a, stk. 4", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 66, stk. 2", "A20250105929", "29", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20250117629", "37", 0⟩, ⟨"§ 33 c, stk. 1", "A20250117629", "23", 0⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250122229", "21", 0⟩, ⟨"§ 26 a, stk. 3", "A20250122229", "4", 0⟩, ⟨"§ 60, stk. 1", "A20250122229", "40 c", 8⟩, ⟨"§ 60, stk. 1", "A20250122229", "40 c", 9⟩, ⟨"§ 60, stk. 1", "A20250122229", "40 c", 10⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 53 a, stk. 4", "A20250122829", "11", 1⟩, ⟨"§ 69 a, stk. 4", "A20250122829", "17", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 74, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250150029", "16 a", 1⟩, ⟨"§ 2, stk. 1", "A20250150029", "16 a", 2⟩, ⟨"§ 2, stk. 1", "A20250150029", "2", 0⟩, ⟨"§ 2, stk. 4", "A20250150029", "2", 2⟩, ⟨"§ 2, stk. 4", "A20250150029", "2", 0⟩, ⟨"§ 2, stk. 6", "A20250150029", "2", 2⟩, ⟨"§ 2, stk. 6", "A20250150029", "2", 0⟩, ⟨"§ 2, stk. 7", "A20250150029", "2", 2⟩, ⟨"§ 2, stk. 7", "A20250150029", "2", 0⟩, ⟨"§ 2, stk. 11", "A20250150029", "5 h", 2⟩, ⟨"§ 2, stk. 11", "A20250150029", "2", 0⟩, ⟨"§ 5, stk. 4", "A20250150029", "10", 0⟩, ⟨"§ 5, stk. 4", "A20250150029", "11", 0⟩, ⟨"§ 5 b, stk. 1", "A20250150029", "8 v", 2⟩, ⟨"§ 5 b, stk. 1", "A20250150029", "8 a", 0⟩, ⟨"§ 5 b, stk. 1", "A20250150029", "12", 2⟩, ⟨"§ 5 b, stk. 1", "A20250150029", "12", 3⟩, ⟨"§ 5 b, stk. 1", "A20250150029", "12", 4⟩, ⟨"§ 5 b, stk. 1", "A20250150029", "10", 0⟩, ⟨"§ 5 b, stk. 1", "A20250150029", "11", 0⟩, ⟨"§ 10, stk. 3", "A20250150029", "28", 0⟩, ⟨"§ 24 b", "A20250150029", "33", 0⟩, ⟨"§ 24 b", "A20250150029", "33 f", 0⟩, ⟨"§ 43, stk. 1", "A20250150029", "7 n", 0⟩, ⟨"§ 43, stk. 2", "A20250150029", "7 n", 0⟩, ⟨"§ 48 b, stk. 2", "A20250150029", "8 m", 5⟩, ⟨"§ 48 f, stk. 1", "A20250150029", "16", 1⟩, ⟨"§ 48 f, stk. 3", "A20250150029", "8 m", 2⟩, ⟨"§ 48 f, stk. 3", "A20250150029", "8 m", 3⟩, ⟨"§ 48 f, stk. 3", "A20250150029", "8 m", 4⟩, ⟨"§ 48 f, stk. 7", "A20250150029", "33 a", 0⟩, ⟨"§ 48 f, stk. 7", "A20250150029", "48 e", 0⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "16", 4⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "16", 5⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "16", 6⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "16", 9⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "16", 0⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "28", 1⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "28", 2⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "16 a", 5⟩, ⟨"§ 49 a, stk. 2", "A20250150029", "16", 3⟩, ⟨"§ 62 d, stk. 1", "A20250150029", "33 a", 0⟩, ⟨"§ 65, stk. 1", "A20250150029", "16 a", 2⟩, ⟨"§ 65, stk. 1", "A20250150029", "16 a", 3⟩, ⟨"§ 65, stk. 5", "A20250150029", "16 a", 4⟩, ⟨"§ 65, stk. 5", "A20250150029", "16 b", 5⟩, ⟨"§ 65, stk. 8", "A20250150029", "16 c", 0⟩, ⟨"§ 65, stk. 12", "A20250150029", "5 h", 2⟩, ⟨"§ 65 a, stk. 1", "A20250150029", "16 a", 1⟩, ⟨"§ 65 a, stk. 1", "A20250150029", "16 a", 2⟩, ⟨"§ 65 a, stk. 2", "A20250150029", "16 b", 0⟩, ⟨"§ 65 a, stk. 2", "A20250150029", "16 a", 0⟩, ⟨"§ 69 a, stk. 1", "A20250150029", "9 a", 0⟩, ⟨"§ 69 a, stk. 1", "A20250150029", "9 b", 0⟩, ⟨"§ 73 e, stk. 1", "A20250150029", "28", 0⟩, ⟨"§ 73 e, stk. 2", "A20250150029", "28", 0⟩, ⟨"§ 73 e, stk. 2", "A20250150029", "28", 7⟩, ⟨"§ 73 e, stk. 4", "A20250150029", "28", 0⟩, ⟨"§ 73 e, stk. 6", "A20250150029", "28", 7⟩, ⟨"§ 73 e, stk. 7", "A20250150029", "28", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 48 f, stk. 7", "A20250150029 § 48 e", "missing_para"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 56, stk. 1", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260002429_0 : List ExtParaRef := [⟨"§ 65 a, stk. 2", "A20260002429", "4", 2⟩, ⟨"§ 65 a, stk. 2", "A20260002429", "4", 3⟩, ⟨"§ 65 a, stk. 2", "A20260002429", "4", 4⟩]
def expectedExtFaults_A20260002429_0 : List ParaFault := []
theorem ext_verified_A20260002429_0 : checkExtParaRefsTo DkLaw.D.A20260002429.law extRefs_A20260002429_0 = expectedExtFaults_A20260002429_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260038129", "66 k", 1⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 49 a, stk. 3", "A20260064229", "87", 0⟩, ⟨"§ 49 a, stk. 3", "A20260064229", "88", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260065829", "47", 0⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 49 a, stk. 3", "A20260079329", "25", 0⟩, ⟨"§ 49 a, stk. 3", "A20260079329", "52", 0⟩, ⟨"§ 49 a, stk. 3", "A20260079329", "74 d", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 49 a, stk. 3", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 49 a, stk. 3", "A20260079329 § 52", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 2, stk. 11", "A20260084929", "4", 0⟩, ⟨"§ 2, stk. 13", "A20260084929", "4", 2⟩, ⟨"§ 10, stk. 3", "A20260084929", "38", 0⟩, ⟨"§ 33 c, stk. 1", "A20260084929", "34", 0⟩, ⟨"§ 33 c, stk. 1", "A20260084929", "35", 0⟩, ⟨"§ 33 c, stk. 1", "A20260084929", "35 a", 0⟩, ⟨"§ 33 d, stk. 1", "A20260084929", "34", 0⟩, ⟨"§ 33 d, stk. 1", "A20260084929", "35", 0⟩, ⟨"§ 33 d, stk. 1", "A20260084929", "35 a", 0⟩, ⟨"§ 43, stk. 2", "A20260084929", "4", 2⟩, ⟨"§ 65, stk. 12", "A20260084929", "4", 0⟩, ⟨"§ 65, stk. 12", "A20260084929", "4 a", 0⟩, ⟨"§ 65, stk. 12", "A20260084929", "4 b", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 25 a, stk. 7", "A20260094029", "10", 0⟩, ⟨"§ 48, stk. 5", "A20260094029", "10", 0⟩, ⟨"§ 48, stk. 7", "A20260094029", "10", 0⟩, ⟨"§ 83, stk. 2", "A20260094029", "10", 0⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 10", "A20260095329", "7", 0⟩, ⟨"§ 5 a, stk. 5", "A20260095329", "7", 0⟩, ⟨"§ 7, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 7, stk. 2", "A20260095329", "1", 1⟩, ⟨"§ 8, stk. 3", "A20260095329", "7", 0⟩, ⟨"§ 8, stk. 3", "A20260095329", "1", 1⟩, ⟨"§ 48 b, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 48 b, stk. 1", "A20260095329", "2", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 49 a, stk. 3", "A20260097029", "33 b", 0⟩, ⟨"§ 49 a, stk. 3", "A20260097029", "33 e", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 2, stk. 1", "A20260098429", "3", 1⟩, ⟨"§ 2, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 2, stk. 1", "A20260098429", "33 a", 3⟩, ⟨"§ 2, stk. 14", "A20260098429", "2", 1⟩, ⟨"§ 44", "A20260098429", "2", 1⟩, ⟨"§ 46, stk. 4", "A20260098429", "2", 1⟩, ⟨"§ 48 e, stk. 1", "A20260098429", "1", 0⟩, ⟨"§ 48 e, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 48 e, stk. 1", "A20260098429", "3", 0⟩, ⟨"§ 65, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 65, stk. 3", "A20260098429", "2", 1⟩, ⟨"§ 65, stk. 4", "A20260098429", "2", 1⟩, ⟨"§ 65, stk. 6", "A20260098429", "1", 0⟩, ⟨"§ 65, stk. 6", "A20260098429", "13", 2⟩, ⟨"§ 65, stk. 6", "A20260098429", "3", 1⟩, ⟨"§ 65, stk. 6", "A20260098429", "1", 1⟩, ⟨"§ 65, stk. 7", "A20260098429", "1", 1⟩, ⟨"§ 65, stk. 8", "A20260098429", "1", 1⟩, ⟨"§ 65, stk. 8", "A20260098429", "3", 1⟩, ⟨"§ 65, stk. 9", "A20260098429", "3", 1⟩, ⟨"§ 65, stk. 10", "A20260098429", "3", 1⟩, ⟨"§ 65, stk. 10", "A20260098429", "1", 1⟩, ⟨"§ 65 a, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 65 a, stk. 1", "A20260098429", "2", 8⟩, ⟨"§ 65 b, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 65 c, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 65 d, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 65 d, stk. 3", "A20260098429", "2", 1⟩, ⟨"§ 67, stk. 2", "A20260098429", "1", 0⟩, ⟨"§ 67, stk. 2", "A20260098429", "2", 1⟩, ⟨"§ 69, stk. 3", "A20260098429", "31", 0⟩, ⟨"§ 69, stk. 3", "A20260098429", "31", 6⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20240046029
