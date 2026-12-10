import DkLaw.Basic
import DkLaw.D.A20160061830
import DkLaw.D.A20220034230
import DkLaw.D.A20240115029
import DkLaw.D.A20240165130
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260020729
import DkLaw.D.A20260024229
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260094029
import DkLaw.D.A20260095329
import DkLaw.D.A20260097029

namespace DkLaw.C.A20260064129
open DkLaw

def extRefs_A20160061830_0 : List ExtParaRef := [⟨"§ 136 e, stk. 2", "A20160061830", "7", 1⟩, ⟨"§ 136 f, stk. 1", "A20160061830", "7", 1⟩]
def expectedExtFaults_A20160061830_0 : List ParaFault := []
theorem ext_verified_A20160061830_0 : checkExtParaRefsTo DkLaw.D.A20160061830.law extRefs_A20160061830_0 = expectedExtFaults_A20160061830_0 := by decide +kernel

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 163 a, stk. 1", "A20220034230", "57 a", 0⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := [⟨"§ 163 a, stk. 1", "A20220034230 § 57 a", "missing_para"⟩]
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 108 c, stk. 2", "A20240115029", "15", 1⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20240165130", "10", 0⟩, ⟨"§ 2, stk. 5", "A20240165130", "13", 0⟩, ⟨"§ 2, stk. 5", "A20240165130", "14", 0⟩, ⟨"§ 2, stk. 5", "A20240165130", "16", 0⟩, ⟨"§ 2, stk. 5", "A20240165130", "17", 0⟩, ⟨"§ 124 a", "A20240165130", "10", 0⟩, ⟨"§ 124 a", "A20240165130", "13", 0⟩, ⟨"§ 124 a", "A20240165130", "14", 0⟩, ⟨"§ 124 a", "A20240165130", "16", 0⟩, ⟨"§ 124 a", "A20240165130", "17", 0⟩, ⟨"§ 124 a", "A20240165130", "124 b", 0⟩, ⟨"§ 124 a", "A20240165130", "129 a", 0⟩, ⟨"§ 131 b, stk. 2", "A20240165130", "10", 0⟩, ⟨"§ 131 b, stk. 2", "A20240165130", "16", 0⟩, ⟨"§ 131 b, stk. 2", "A20240165130", "17", 0⟩, ⟨"§ 131 b, stk. 2", "A20240165130", "128 b", 1⟩, ⟨"§ 131 b, stk. 2", "A20240165130", "128 g", 1⟩, ⟨"§ 131 b, stk. 2", "A20240165130", "128 h", 1⟩, ⟨"§ 136", "A20240165130", "10", 0⟩, ⟨"§ 136", "A20240165130", "16", 0⟩, ⟨"§ 136", "A20240165130", "17", 0⟩, ⟨"§ 136", "A20240165130", "136 a", 0⟩, ⟨"§ 136 b", "A20240165130", "10", 0⟩, ⟨"§ 136 b", "A20240165130", "16", 0⟩, ⟨"§ 136 b", "A20240165130", "17", 0⟩, ⟨"§ 136 b", "A20240165130", "136 c", 0⟩, ⟨"§ 136 b", "A20240165130", "136 f", 0⟩, ⟨"§ 137 d, stk. 1", "A20240165130", "10", 0⟩, ⟨"§ 137 d, stk. 1", "A20240165130", "9", 2⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := [⟨"§ 124 a", "A20240165130 § 124 b", "missing_para"⟩, ⟨"§ 124 a", "A20240165130 § 129 a", "missing_para"⟩, ⟨"§ 131 b, stk. 2", "A20240165130 § 128 b", "missing_para"⟩, ⟨"§ 131 b, stk. 2", "A20240165130 § 128 g", "missing_para"⟩, ⟨"§ 131 b, stk. 2", "A20240165130 § 128 h", "missing_para"⟩, ⟨"§ 136", "A20240165130 § 136 a", "missing_para"⟩, ⟨"§ 136 b", "A20240165130 § 136 c", "missing_para"⟩, ⟨"§ 136 b", "A20240165130 § 136 f", "missing_para"⟩]
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20250129429", "16", 1⟩, ⟨"§ 2, stk. 4", "A20250129429", "68", 0⟩, ⟨"§ 2, stk. 4", "A20250129429", "69", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 130 a, stk. 2", "A20250129829", "51 e", 0⟩, ⟨"§ 130 a, stk. 2", "A20250129829", "54", 3⟩, ⟨"§ 130 a, stk. 5", "A20250129829", "51 e", 0⟩, ⟨"§ 130 a, stk. 5", "A20250129829", "54", 3⟩, ⟨"§ 135, stk. 1", "A20250129829", "131", 0⟩, ⟨"§ 135, stk. 1", "A20250129829", "131 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 135, stk. 1", "A20250129829 § 131 a", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 108 b, stk. 1", "A20260020729", "58 a", 1⟩, ⟨"§ 163 a, stk. 1", "A20260020729", "63", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260024229", "4", 0⟩, ⟨"§ 5, stk. 7", "A20260024229", "2", 0⟩, ⟨"§ 13 c, stk. 8", "A20260024229", "4", 0⟩, ⟨"§ 14, stk. 3", "A20260024229", "4", 0⟩, ⟨"§ 135 a, stk. 1", "A20260024229", "2", 0⟩, ⟨"§ 137 m, stk. 4", "A20260024229", "2", 0⟩, ⟨"§ 148 a, stk. 1", "A20260024229", "4", 0⟩, ⟨"§ 148 a, stk. 3", "A20260024229", "3", 1⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 104 a", "A20260064229", "84", 0⟩, ⟨"§ 114, stk. 4", "A20260064229", "90", 0⟩, ⟨"§ 161, stk. 1", "A20260064229", "86", 0⟩, ⟨"§ 161, stk. 1", "A20260064229", "87", 0⟩, ⟨"§ 176, stk. 1", "A20260064229", "75", 0⟩, ⟨"§ 176, stk. 1", "A20260064229", "76", 0⟩, ⟨"§ 176, stk. 1", "A20260064229", "87", 0⟩, ⟨"§ 176, stk. 1", "A20260064229", "88", 0⟩, ⟨"§ 176, stk. 2", "A20260064229", "114", 0⟩, ⟨"§ 176, stk. 2", "A20260064229", "120", 0⟩, ⟨"§ 176, stk. 2", "A20260064229", "198", 1⟩, ⟨"§ 176, stk. 2", "A20260064229", "198", 2⟩, ⟨"§ 181, stk. 3", "A20260064229", "43", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 12 e, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 96 b, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 109, stk. 5", "A20260068029", "9", 0⟩, ⟨"§ 109, stk. 6", "A20260068029", "9", 0⟩, ⟨"§ 110, stk. 6", "A20260068029", "9", 0⟩, ⟨"§ 110, stk. 6", "A20260068029", "9 b", 0⟩, ⟨"§ 110, stk. 7", "A20260068029", "9", 0⟩, ⟨"§ 110, stk. 7", "A20260068029", "9 b", 0⟩, ⟨"§ 131, stk. 3", "A20260068029", "66", 0⟩, ⟨"§ 131, stk. 3", "A20260068029", "69", 0⟩, ⟨"§ 131, stk. 3", "A20260068029", "70", 0⟩, ⟨"§ 131, stk. 3", "A20260068029", "74", 0⟩, ⟨"§ 135 a, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 135 a, stk. 1", "A20260068029", "9 b", 0⟩, ⟨"§ 137 f, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 137 m, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 137 m, stk. 1", "A20260068029", "9 a", 0⟩, ⟨"§ 137 m, stk. 4", "A20260068029", "9", 0⟩, ⟨"§ 137 m, stk. 4", "A20260068029", "9 a", 0⟩, ⟨"§ 148, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 148, stk. 1", "A20260068029", "9 b", 0⟩, ⟨"§ 148, stk. 2", "A20260068029", "9", 0⟩, ⟨"§ 148, stk. 2", "A20260068029", "9 b", 0⟩, ⟨"§ 148, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 148, stk. 3", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 165, stk. 2", "A20260094029", "18 a", 7⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 173, stk. 2", "A20260095329", "42 a", 1⟩, ⟨"§ 181, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 181, stk. 1", "A20260095329", "8", 0⟩, ⟨"§ 181, stk. 1", "A20260095329", "9 b", 0⟩, ⟨"§ 181, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 181, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 181, stk. 1", "A20260095329", "9 c", 0⟩, ⟨"§ 181, stk. 1", "A20260095329", "9 e", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 97, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 97, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 100, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 103, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 141, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20260064129
