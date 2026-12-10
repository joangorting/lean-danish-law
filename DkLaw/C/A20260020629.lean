import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240015229
import DkLaw.D.A20240020929
import DkLaw.D.A20240028029
import DkLaw.D.A20240165130
import DkLaw.D.A20250129429
import DkLaw.D.A20260064229
import DkLaw.D.A20260066929
import DkLaw.D.A20260068029
import DkLaw.D.A20260080829
import DkLaw.D.A20260097629
import DkLaw.D.A20260102429

namespace DkLaw.C.A20260020629
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 45, stk. 11", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20240015229", "35", 1⟩, ⟨"§ 25 a, stk. 2", "A20240015229", "35", 0⟩, ⟨"§ 25 a, stk. 4", "A20240015229", "38", 0⟩, ⟨"§ 25 a, stk. 5", "A20240015229", "38", 0⟩, ⟨"§ 25 b, stk. 2", "A20240015229", "35", 0⟩, ⟨"§ 25 b, stk. 4", "A20240015229", "12", 0⟩, ⟨"§ 25 b, stk. 4", "A20240015229", "14", 0⟩, ⟨"§ 25 b, stk. 5", "A20240015229", "12", 0⟩, ⟨"§ 25 b, stk. 5", "A20240015229", "14", 0⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 45, stk. 4", "A20240020929", "46", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20240028029", "120", 0⟩, ⟨"§ 28, stk. 3", "A20240028029", "126", 0⟩, ⟨"§ 36, stk. 2", "A20240028029", "96", 0⟩, ⟨"§ 36, stk. 2", "A20240028029", "97 a", 0⟩, ⟨"§ 49 b, stk. 1", "A20240028029", "126", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 27, stk. 3", "A20240165130", "24", 0⟩, ⟨"§ 28, stk. 2", "A20240165130", "24", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 49 a, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 49 a, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 49 a, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 49 a, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 49 a, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 49 a, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 49 b, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 49 b, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 49 b, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 49 b, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 49 b, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 49 b, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 49 c, stk. 1", "A20250129429", "81 a", 0⟩, ⟨"§ 49 c, stk. 1", "A20250129429", "244", 2⟩, ⟨"§ 49 c, stk. 1", "A20250129429", "245", 1⟩, ⟨"§ 53 b, stk. 2", "A20250129429", "101 a", 1⟩, ⟨"§ 53 b, stk. 2", "A20250129429", "114 c", 3⟩, ⟨"§ 53 b, stk. 2", "A20250129429", "114 d", 0⟩, ⟨"§ 53 b, stk. 2", "A20250129429", "114 e", 0⟩, ⟨"§ 53 b, stk. 2", "A20250129429", "114 g", 0⟩, ⟨"§ 53 b, stk. 2", "A20250129429", "114 j", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 27, stk. 3", "A20260064229", "87", 0⟩, ⟨"§ 28, stk. 2", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 8 b, stk. 1", "A20260066929", "5 a", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 49, stk. 2", "A20260068029", "11", 0⟩, ⟨"§ 54, stk. 1", "A20260068029", "64 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 28, stk. 2", "A20260080829", "57", 8⟩, ⟨"§ 36, stk. 2", "A20260080829", "53", 25⟩, ⟨"§ 36, stk. 2", "A20260080829", "48", 8⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 28, stk. 2", "A20260080829 § 57, stk. 8", "stk_out_of_range"⟩, ⟨"§ 36, stk. 2", "A20260080829 § 53, stk. 25", "stk_out_of_range"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 44, stk. 1", "A20260097629", "2 a", 0⟩, ⟨"§ 44, stk. 2", "A20260097629", "15", 0⟩, ⟨"§ 45, stk. 9", "A20260097629", "15", 1⟩, ⟨"§ 45, stk. 13", "A20260097629", "28", 0⟩, ⟨"§ 47, stk. 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 49 a, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 49 b, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 53 a, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 53 a, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 53 b, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 53 b, stk. 2", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20260020629
