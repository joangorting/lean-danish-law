import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20150123829
import DkLaw.D.A20230067830
import DkLaw.D.A20230151029
import DkLaw.D.A20240046029
import DkLaw.D.A20250060329
import DkLaw.D.A20250105429
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260001329
import DkLaw.D.A20260043229

namespace DkLaw.C.A20260094029
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 1 b, stk. 3", "A20140045929", "9 a", 0⟩, ⟨"§ 1 b, stk. 3", "A20140045929", "9 b", 0⟩, ⟨"§ 5, stk. 1", "A20140045929", "5", 1⟩, ⟨"§ 5, stk. 1", "A20140045929", "5", 2⟩, ⟨"§ 8 b, stk. 1", "A20140045929", "5", 1⟩, ⟨"§ 8 b, stk. 1", "A20140045929", "5", 2⟩, ⟨"§ 8 c", "A20140045929", "5", 1⟩, ⟨"§ 8 c", "A20140045929", "5", 2⟩, ⟨"§ 18 d, stk. 4", "A20140045929", "5", 1⟩, ⟨"§ 18 j, stk. 3", "A20140045929", "5", 1⟩, ⟨"§ 18 j, stk. 3", "A20140045929", "5", 2⟩, ⟨"§ 18 l, stk. 1", "A20140045929", "5", 1⟩, ⟨"§ 18 l, stk. 1", "A20140045929", "5", 2⟩, ⟨"§ 18 l, stk. 3", "A20140045929", "5", 1⟩, ⟨"§ 18 l, stk. 3", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 3 b, stk. 1", "A20150123829", "23", 2⟩, ⟨"§ 5 a, stk. 3", "A20150123829", "27", 2⟩, ⟨"§ 18 a, stk. 4", "A20150123829", "5", 1⟩, ⟨"§ 18 a, stk. 5", "A20150123829", "5", 1⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20230067830_0 : List ExtParaRef := [⟨"§ 1 a, stk. 1", "A20230067830", "4", 0⟩, ⟨"§ 1 a, stk. 1", "A20230067830", "11", 0⟩]
def expectedExtFaults_A20230067830_0 : List ParaFault := []
theorem ext_verified_A20230067830_0 : checkExtParaRefsTo DkLaw.D.A20230067830.law extRefs_A20230067830_0 = expectedExtFaults_A20230067830_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 4, stk. 7", "A20230151029", "75", 1⟩, ⟨"§ 8 b, stk. 1", "A20230151029", "75", 1⟩, ⟨"§ 8 b, stk. 1", "A20230151029", "75", 4⟩, ⟨"§ 18 j, stk. 3", "A20230151029", "75", 1⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 8 b, stk. 1", "A20240046029", "62", 0⟩, ⟨"§ 8 b, stk. 1", "A20240046029", "62 a", 0⟩, ⟨"§ 10, stk. 2", "A20240046029", "48 e", 0⟩, ⟨"§ 10, stk. 3", "A20240046029", "46", 0⟩, ⟨"§ 10, stk. 3", "A20240046029", "49", 0⟩, ⟨"§ 10, stk. 3", "A20240046029", "48", 6⟩, ⟨"§ 10, stk. 11", "A20240046029", "43", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "46", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "48", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "48 a", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "49", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "51", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "56", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "57", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "68", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "70", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "73 a", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "83", 0⟩, ⟨"§ 10, stk. 11", "A20240046029", "86", 0⟩, ⟨"§ 12, stk. 2", "A20240046029", "55", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250060329_0 : List ExtParaRef := [⟨"§ 4, stk. 7", "A20250060329", "11", 2⟩]
def expectedExtFaults_A20250060329_0 : List ParaFault := []
theorem ext_verified_A20250060329_0 : checkExtParaRefsTo DkLaw.D.A20250060329.law extRefs_A20250060329_0 = expectedExtFaults_A20250060329_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20250122829", "35 a", 4⟩, ⟨"§ 17, stk. 1", "A20250122829", "35 a", 5⟩, ⟨"§ 18 f, stk. 2", "A20250122829", "26", 0⟩, ⟨"§ 18 f, stk. 2", "A20250122829", "27", 1⟩, ⟨"§ 18 g, stk. 2", "A20250122829", "26", 0⟩, ⟨"§ 18 g, stk. 2", "A20250122829", "27", 1⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 15, stk. 1", "A20250129429", "70", 0⟩, ⟨"§ 15, stk. 1", "A20250129429", "74 a", 0⟩, ⟨"§ 15, stk. 5", "A20250129429", "97 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 12 c, stk. 1", "A20250129829", "493", 1⟩, ⟨"§ 12 c, stk. 1", "A20250129829", "12 a", 1⟩, ⟨"§ 12 c, stk. 2", "A20250129829", "493", 1⟩, ⟨"§ 12 c, stk. 2", "A20250129829", "493", 2⟩, ⟨"§ 12 c, stk. 2", "A20250129829", "496", 0⟩, ⟨"§ 12 d", "A20250129829", "486", 2⟩, ⟨"§ 18, stk. 1", "A20250129829", "499", 0⟩, ⟨"§ 18, stk. 1", "A20250129829", "503", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 12 c, stk. 1", "A20250129829 § 12 a", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1 a, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3 a, stk. 2", "A20260043229", "43", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20260094029
