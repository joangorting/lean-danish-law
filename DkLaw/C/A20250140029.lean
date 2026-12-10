import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250108029
import DkLaw.D.A20250129429
import DkLaw.D.A20260064129
import DkLaw.D.A20260066729

namespace DkLaw.C.A20250140029
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 6 c, stk. 1", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 2", "A20250108029", "12", 0⟩, ⟨"§ 2", "A20250108029", "14 a", 0⟩, ⟨"§ 2", "A20250108029", "26 a", 0⟩, ⟨"§ 6 b, stk. 1", "A20250108029", "3", 0⟩, ⟨"§ 6 b, stk. 1", "A20250108029", "4", 1⟩, ⟨"§ 6 b, stk. 1", "A20250108029", "6", 2⟩, ⟨"§ 6 b, stk. 1", "A20250108029", "8", 0⟩, ⟨"§ 6 b, stk. 1", "A20250108029", "13", 1⟩, ⟨"§ 6 b, stk. 1", "A20250108029", "14 a", 0⟩, ⟨"§ 6 b, stk. 2", "A20250108029", "14", 0⟩, ⟨"§ 6 b, stk. 2", "A20250108029", "15", 1⟩, ⟨"§ 6 b, stk. 3", "A20250108029", "1", 0⟩, ⟨"§ 6 b, stk. 3", "A20250108029", "2", 0⟩, ⟨"§ 6 b, stk. 3", "A20250108029", "12", 0⟩, ⟨"§ 6 c, stk. 2", "A20250108029", "16", 0⟩, ⟨"§ 9, stk. 2", "A20250108029", "15", 0⟩, ⟨"§ 9 a", "A20250108029", "15", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20250129429", "101 a", 0⟩, ⟨"§ 1, stk. 5", "A20250129429", "114", 0⟩, ⟨"§ 1, stk. 5", "A20250129429", "114 j", 0⟩, ⟨"§ 3, stk. 1", "A20250129429", "49", 2⟩, ⟨"§ 10, stk. 2", "A20250129429", "210", 0⟩, ⟨"§ 10, stk. 2", "A20250129429", "216", 0⟩, ⟨"§ 10, stk. 2", "A20250129429", "222", 0⟩, ⟨"§ 10, stk. 2", "A20250129429", "224", 0⟩, ⟨"§ 10, stk. 2", "A20250129429", "225", 0⟩, ⟨"§ 10, stk. 2", "A20250129429", "226", 0⟩, ⟨"§ 10, stk. 2", "A20250129429", "227", 1⟩, ⟨"§ 10, stk. 2", "A20250129429", "218", 0⟩, ⟨"§ 10, stk. 2", "A20250129429", "221", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20250129429 § 49", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20250129429 § 221", "repealed_para"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260064129", "92", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20260066729", "48", 5⟩, ⟨"§ 13, stk. 3", "A20260066729", "49 b", 1⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.A20250140029
