import DkLaw.Basic
import DkLaw.D.A20210272929
import DkLaw.D.A20230067830
import DkLaw.D.A20240001229
import DkLaw.D.A20240020929
import DkLaw.D.A20240046029
import DkLaw.D.A20240116229
import DkLaw.D.A20240124329
import DkLaw.D.A20250105929
import DkLaw.D.A20250117629
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250150029
import DkLaw.D.A20260084229
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20240104029
open DkLaw

def extRefs_A20210272929_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20210272929", "4", 7⟩]
def expectedExtFaults_A20210272929_0 : List ParaFault := [⟨"§ 8, stk. 3", "A20210272929 § 4, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20210272929_0 : checkExtParaRefsTo DkLaw.D.A20210272929.law extRefs_A20210272929_0 = expectedExtFaults_A20210272929_0 := by decide +kernel

def extRefs_A20230067830_0 : List ExtParaRef := [⟨"§ 16", "A20230067830", "31", 1⟩]
def expectedExtFaults_A20230067830_0 : List ParaFault := []
theorem ext_verified_A20230067830_0 : checkExtParaRefsTo DkLaw.D.A20230067830.law extRefs_A20230067830_0 = expectedExtFaults_A20230067830_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 12, stk. 4", "A20240001229", "2", 0⟩, ⟨"§ 16 c, stk. 5", "A20240001229", "2", 0⟩, ⟨"§ 16 c, stk. 5", "A20240001229", "12", 4⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := [⟨"§ 16 c, stk. 5", "A20240001229 § 12, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20240020929", "38", 1⟩, ⟨"§ 8, stk. 3", "A20240020929", "38", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 7", "A20240046029", "49 d", 1⟩, ⟨"§ 2, stk. 7", "A20240046029", "49 d", 4⟩, ⟨"§ 2, stk. 8", "A20240046029", "46", 6⟩, ⟨"§ 10 a, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 10 a, stk. 1", "A20240046029", "2", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 5 a, stk. 3", "A20240116229", "11", 0⟩, ⟨"§ 5 a, stk. 3", "A20240116229", "17", 0⟩, ⟨"§ 11 a", "A20240116229", "159", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 16", "A20240124329", "14 b", 2⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250105929", "29", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20250117629", "4", 2⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 5 g, stk. 1", "A20250122829", "11", 1⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20250129429", "289", 0⟩, ⟨"§ 17, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20250129829", "627", 0⟩, ⟨"§ 14, stk. 3", "A20250129829", "628", 1⟩, ⟨"§ 14, stk. 3", "A20250129829", "630", 1⟩, ⟨"§ 14, stk. 3", "A20250129829", "632", 1⟩, ⟨"§ 14, stk. 3", "A20250129829", "634", 0⟩, ⟨"§ 14, stk. 3", "A20250129829", "635", 1⟩, ⟨"§ 14, stk. 3", "A20250129829", "637", 0⟩, ⟨"§ 14, stk. 3", "A20250129829", "638", 2⟩, ⟨"§ 14, stk. 3", "A20250129829", "639", 0⟩, ⟨"§ 14, stk. 5", "A20250129829", "630", 1⟩, ⟨"§ 14, stk. 6", "A20250129829", "634", 0⟩, ⟨"§ 14, stk. 8", "A20250129829", "634", 0⟩, ⟨"§ 18, stk. 1", "A20250129829", "752", 1⟩, ⟨"§ 18, stk. 2", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20250150029", "2", 2⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 16", "A20260084229", "53", 0⟩, ⟨"§ 16", "A20260084229", "53 a", 0⟩, ⟨"§ 16", "A20260084229", "9 u", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20260084929", "4", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 16 b, stk. 2", "A20260098429", "29 b", 6⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20240104029
