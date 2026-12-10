import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20150123829
import DkLaw.D.A20200014529
import DkLaw.D.A20250105429
import DkLaw.D.A20250108029
import DkLaw.D.A20250122129
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260020629
import DkLaw.D.A20260043229
import DkLaw.D.A20260044229
import DkLaw.D.A20260044529
import DkLaw.D.A20260079329
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629

namespace DkLaw.C.A20260066729
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 55, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 36, stk. 3", "A20150123829", "3", 1⟩, ⟨"§ 36, stk. 5", "A20150123829", "3", 1⟩, ⟨"§ 36, stk. 5", "A20150123829", "3", 2⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 76 b, stk. 3", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 34 b", "A20250105429", "7", 0⟩, ⟨"§ 52 a", "A20250105429", "7", 0⟩, ⟨"§ 56 a", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 81, stk. 1", "A20250108029", "10", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 37, stk. 4", "A20250122129", "8", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10 a, stk. 1", "A20250129429", "114", 0⟩, ⟨"§ 10 a, stk. 1", "A20250129429", "114 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 37, stk. 2", "A20250129829", "1018", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 18 d, stk. 2", "A20260020629", "18 b", 2⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := [⟨"§ 18 d, stk. 2", "A20260020629 § 18 b", "missing_para"⟩]
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 71, stk. 2", "A20260043229", "345", 7⟩, ⟨"§ 76 a, stk. 2", "A20260043229", "355", 0⟩, ⟨"§ 76 b, stk. 1", "A20260043229", "345", 7⟩, ⟨"§ 76 b, stk. 1", "A20260043229", "71", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 34 a, stk. 1", "A20260044229", "72", 3⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 70 e, stk. 3", "A20260044529", "147", 1⟩, ⟨"§ 70 e, stk. 4", "A20260044529", "147", 1⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 17 a, stk. 4", "A20260079329", "76", 0⟩, ⟨"§ 17 a, stk. 4", "A20260079329", "77 a", 3⟩, ⟨"§ 17 a, stk. 4", "A20260079329", "77 a", 4⟩, ⟨"§ 17 a, stk. 4", "A20260079329", "77 b", 1⟩, ⟨"§ 17 a, stk. 4", "A20260079329", "77 b", 2⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 20, stk. 4", "A20260097029", "1 a", 0⟩, ⟨"§ 84 b, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 84 c, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 45", "A20260097629", "28", 0⟩, ⟨"§ 66, stk. 8", "A20260097629", "63", 0⟩, ⟨"§ 66, stk. 8", "A20260097629", "24 d", 1⟩, ⟨"§ 66, stk. 8", "A20260097629", "24 d", 7⟩, ⟨"§ 66, stk. 9", "A20260097629", "63", 0⟩, ⟨"§ 66, stk. 9", "A20260097629", "24 d", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"§ 66, stk. 8", "A20260097629 § 63", "missing_para"⟩, ⟨"§ 66, stk. 9", "A20260097629 § 63", "missing_para"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20260066729
