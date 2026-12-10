import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20200005329
import DkLaw.D.A20200014529
import DkLaw.D.A20240028029
import DkLaw.D.A20250105429
import DkLaw.D.A20250122129
import DkLaw.D.A20250129429
import DkLaw.D.A20260020629
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260079329
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029

namespace DkLaw.C.A20260097629
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 17, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20200005329_0 : List ExtParaRef := [⟨"§ 17 s, stk. 1", "A20200005329", "17", 0⟩]
def expectedExtFaults_A20200005329_0 : List ParaFault := []
theorem ext_verified_A20200005329_0 : checkExtParaRefsTo DkLaw.D.A20200005329.law extRefs_A20200005329_0 = expectedExtFaults_A20200005329_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 27 g, stk. 3", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 2 a, stk. 4", "A20240028029", "123", 0⟩, ⟨"§ 2 a, stk. 4", "A20240028029", "125", 0⟩, ⟨"§ 17 s, stk. 1", "A20240028029", "138 a", 0⟩, ⟨"§ 17 s, stk. 1", "A20240028029", "126", 0⟩, ⟨"§ 17 s, stk. 1", "A20240028029", "136", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 30, stk. 4", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 17 s, stk. 1", "A20250122129", "67", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 32, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 17 s, stk. 1", "A20260020629", "47", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20260043229", "345", 12⟩, ⟨"§ 27 f, stk. 3", "A20260043229", "355", 0⟩, ⟨"§ 27 g, stk. 1", "A20260043229", "27", 2⟩, ⟨"§ 27 g, stk. 1", "A20260043229", "345", 12⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 27 g, stk. 1", "A20260043229 § 27", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 24 b, stk. 1", "A20260044529", "143", 1⟩, ⟨"§ 24 b, stk. 2", "A20260044529", "143", 1⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064129", "103", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 2 a, stk. 5", "A20260064229", "59", 0⟩, ⟨"§ 2 a, stk. 5", "A20260064229", "87", 0⟩, ⟨"§ 2 a, stk. 5", "A20260064229", "88", 0⟩, ⟨"§ 2 c, stk. 2", "A20260064229", "59", 0⟩, ⟨"§ 2 c, stk. 2", "A20260064229", "87", 0⟩, ⟨"§ 2 c, stk. 2", "A20260064229", "88", 0⟩, ⟨"§ 2 c, stk. 2", "A20260064229", "59", 4⟩, ⟨"§ 2 c, stk. 2", "A20260064229", "87", 4⟩, ⟨"§ 2 c, stk. 2", "A20260064229", "88", 6⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 17 s, stk. 1", "A20260079329", "80 b", 0⟩, ⟨"§ 17 s, stk. 1", "A20260079329", "27 a", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 17 s, stk. 1", "A20260080729", "14 a", 0⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2 b", "A20260080829", "74 o", 0⟩, ⟨"§ 17 s, stk. 1", "A20260080829", "85", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2 a, stk. 6", "A20260097029", "16", 0⟩, ⟨"§ 2 a, stk. 6", "A20260097029", "26 a", 0⟩, ⟨"§ 2 a, stk. 6", "A20260097029", "26 g", 0⟩, ⟨"§ 14 c", "A20260097029", "1 a", 0⟩, ⟨"§ 17 r, stk. 1", "A20260097029", "33 b", 0⟩, ⟨"§ 17 r, stk. 1", "A20260097029", "33 c", 0⟩, ⟨"§ 17 r, stk. 4", "A20260097029", "1 a", 0⟩, ⟨"§ 17 r, stk. 6", "A20260097029", "33 c", 4⟩, ⟨"§ 17 r, stk. 6", "A20260097029", "33 d", 3⟩, ⟨"§ 17 r, stk. 6", "A20260097029", "33 d", 5⟩, ⟨"§ 17 s, stk. 1", "A20260097029", "33 f", 0⟩, ⟨"§ 17 s, stk. 5", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20260097629
