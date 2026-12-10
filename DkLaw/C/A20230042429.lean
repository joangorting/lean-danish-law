import DkLaw.Basic
import DkLaw.D.A20140033029
import DkLaw.D.A20160115629
import DkLaw.D.A20240046029
import DkLaw.D.A20260067529

namespace DkLaw.C.A20230042429
open DkLaw

def extRefs_A20140033029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20140033029", "1", 4⟩, ⟨"§ 1, stk. 3", "A20140033029", "3", 0⟩]
def expectedExtFaults_A20140033029_0 : List ParaFault := []
theorem ext_verified_A20140033029_0 : checkExtParaRefsTo DkLaw.D.A20140033029.law extRefs_A20140033029_0 = expectedExtFaults_A20140033029_0 := by decide +kernel

def extRefs_A20160115629_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20160115629", "8", 2⟩, ⟨"§ 11, stk. 2", "A20160115629", "33", 0⟩, ⟨"§ 11, stk. 2", "A20160115629", "21", 2⟩, ⟨"§ 11, stk. 2", "A20160115629", "21", 3⟩, ⟨"§ 11, stk. 2", "A20160115629", "22 a", 2⟩, ⟨"§ 11, stk. 2", "A20160115629", "22 a", 3⟩]
def expectedExtFaults_A20160115629_0 : List ParaFault := []
theorem ext_verified_A20160115629_0 : checkExtParaRefsTo DkLaw.D.A20160115629.law extRefs_A20160115629_0 = expectedExtFaults_A20160115629_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 15, stk. 4", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260067529", "42 a", 0⟩, ⟨"§ 1, stk. 2", "A20260067529", "43", 0⟩, ⟨"§ 5, stk. 7", "A20260067529", "43 a", 1⟩, ⟨"§ 5, stk. 8", "A20260067529", "44 c", 0⟩, ⟨"§ 7 a, stk. 3", "A20260067529", "42 a", 2⟩, ⟨"§ 7 a, stk. 3", "A20260067529", "43", 2⟩, ⟨"§ 17 a, stk. 2", "A20260067529", "4", 0⟩, ⟨"§ 17 b, stk. 2", "A20260067529", "7", 0⟩, ⟨"§ 17 b, stk. 8", "A20260067529", "46", 1⟩, ⟨"§ 17 b, stk. 8", "A20260067529", "46", 2⟩, ⟨"§ 17 b, stk. 8", "A20260067529", "46", 3⟩, ⟨"§ 17 b, stk. 8", "A20260067529", "46", 4⟩, ⟨"§ 17 b, stk. 8", "A20260067529", "46", 5⟩, ⟨"§ 17 b, stk. 8", "A20260067529", "48", 0⟩, ⟨"§ 17 g, stk. 4", "A20260067529", "42 c", 0⟩, ⟨"§ 17 g, stk. 4", "A20260067529", "43 a", 0⟩, ⟨"§ 17 g, stk. 4", "A20260067529", "42 b", 0⟩, ⟨"§ 23, stk. 6", "A20260067529", "7", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.A20230042429
