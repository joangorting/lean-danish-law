import DkLaw.Basic
import DkLaw.D.A20260024229
import DkLaw.D.A20260053529
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260066729
import DkLaw.D.A20260070029
import DkLaw.D.A20260087029

namespace DkLaw.C.B20250051705
open DkLaw

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260024229", "4", 1⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260053529_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260053529", "1", 0⟩]
def expectedExtFaults_A20260053529_0 : List ParaFault := []
theorem ext_verified_A20260053529_0 : checkExtParaRefsTo DkLaw.D.A20260053529.law extRefs_A20260053529_0 = expectedExtFaults_A20260053529_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260064129", "103", 0⟩, ⟨"§ 4, stk. 3", "A20260064129", "104", 0⟩, ⟨"§ 4, stk. 3", "A20260064129", "107", 0⟩, ⟨"§ 4, stk. 3", "A20260064129", "110", 0⟩, ⟨"§ 4, stk. 3", "A20260064129", "192", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 4, stk. 3", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260064229", "43", 1⟩, ⟨"§ 4, stk. 3", "A20260064229", "43", 3⟩, ⟨"§ 4, stk. 3", "A20260064229", "83", 0⟩, ⟨"§ 4, stk. 3", "A20260064229", "84", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066729", "48", 1⟩, ⟨"§ 1, stk. 2", "A20260066729", "6", 0⟩, ⟨"§ 3, stk. 1", "A20260066729", "48", 5⟩, ⟨"§ 3, stk. 1", "A20260066729", "49 a", 2⟩, ⟨"§ 3, stk. 2", "A20260066729", "48", 2⟩, ⟨"§ 4, stk. 1", "A20260066729", "49 a", 2⟩, ⟨"§ 6, stk. 1", "A20260066729", "49 a", 1⟩, ⟨"§ 6, stk. 1", "A20260066729", "49 b", 1⟩, ⟨"§ 6, stk. 2", "A20260066729", "49 a", 1⟩, ⟨"§ 6, stk. 2", "A20260066729", "49 b", 5⟩, ⟨"§ 6, stk. 3", "A20260066729", "49 a", 3⟩, ⟨"§ 7, stk. 1", "A20260066729", "49 b", 0⟩, ⟨"§ 8, stk. 1", "A20260066729", "31", 0⟩, ⟨"§ 8, stk. 2", "A20260066729", "49 b", 1⟩, ⟨"§ 9, stk. 1", "A20260066729", "49 a", 2⟩, ⟨"§ 9, stk. 1", "A20260066729", "49 b", 4⟩, ⟨"§ 9, stk. 3", "A20260066729", "49 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260066729", "49 a", 5⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260070029", "11 b", 3⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260087029", "3", 2⟩, ⟨"§ 4, stk. 3", "A20260087029", "20", 3⟩, ⟨"§ 4, stk. 3", "A20260087029", "20", 5⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20250051705
