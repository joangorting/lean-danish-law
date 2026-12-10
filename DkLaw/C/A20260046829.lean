import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20240142029
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129
import DkLaw.D.A20250110429
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529
import DkLaw.D.A20260046429

namespace DkLaw.C.A20260046829
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 133, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 133, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 164, stk. 1", "A20240142029", "20", 0⟩, ⟨"§ 164, stk. 1", "A20240142029", "22", 2⟩, ⟨"§ 164, stk. 1", "A20240142029", "23", 1⟩, ⟨"§ 164, stk. 1", "A20240142029", "27", 1⟩, ⟨"§ 164, stk. 1", "A20240142029", "28", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := [⟨"§ 164, stk. 1", "A20240142029 § 22, stk. 2", "stk_out_of_range"⟩, ⟨"§ 164, stk. 1", "A20240142029 § 23", "repealed_para"⟩]
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 155, stk. 1", "A20250020629", "31", 8⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 66 e, stk. 1", "A20250033129", "49 a", 4⟩, ⟨"§ 136, stk. 5", "A20250033129", "366", 0⟩, ⟨"§ 136, stk. 5", "A20250033129", "367", 1⟩, ⟨"§ 136, stk. 5", "A20250033129", "367", 4⟩, ⟨"§ 136, stk. 5", "A20250033129", "371", 0⟩, ⟨"§ 136, stk. 5", "A20250033129", "9", 1⟩, ⟨"§ 144", "A20250033129", "233", 0⟩, ⟨"§ 144", "A20250033129", "234", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250110429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250110429", "3", 0⟩]
def expectedExtFaults_A20250110429_0 : List ParaFault := []
theorem ext_verified_A20250110429_0 : checkExtParaRefsTo DkLaw.D.A20250110429.law extRefs_A20250110429_0 = expectedExtFaults_A20250110429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 170, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 170, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 16, stk. 7", "A20260043229", "157 a", 0⟩, ⟨"§ 16, stk. 7", "A20260043229", "157 b", 0⟩, ⟨"§ 16, stk. 11", "A20260043229", "10", 0⟩, ⟨"§ 16, stk. 11", "A20260043229", "126 a", 2⟩, ⟨"§ 66 b, stk. 1", "A20260043229", "160", 2⟩, ⟨"§ 156", "A20260043229", "345", 0⟩, ⟨"§ 171, stk. 1", "A20260043229", "156", 0⟩, ⟨"§ 171, stk. 1", "A20260043229", "345", 12⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 66 b, stk. 1", "A20260043229 § 160", "repealed_para"⟩, ⟨"§ 171, stk. 1", "A20260043229 § 156", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 146, stk. 6", "A20260044529", "119", 0⟩, ⟨"§ 153, stk. 3", "A20260044529", "130", 0⟩, ⟨"§ 153, stk. 3", "A20260044529", "134", 0⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 155, stk. 1", "A20260046429", "213", 1⟩, ⟨"§ 155, stk. 1", "A20260046429", "213", 2⟩, ⟨"§ 155, stk. 1", "A20260046429", "213", 3⟩, ⟨"§ 155, stk. 1", "A20260046429", "213", 4⟩, ⟨"§ 155, stk. 1", "A20260046429", "213", 5⟩, ⟨"§ 155, stk. 1", "A20260046429", "213", 8⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.A20260046829
