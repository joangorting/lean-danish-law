import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20130010029
import DkLaw.D.A20200135029
import DkLaw.D.A20200135429
import DkLaw.D.A20250031829
import DkLaw.D.A20250101729

namespace DkLaw.C.B20000069105
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20120010129", "2", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20130010029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20130010029", "17", 1⟩, ⟨"§ 1, stk. 3", "A20130010029", "17", 2⟩]
def expectedExtFaults_A20130010029_0 : List ParaFault := []
theorem ext_verified_A20130010029_0 : checkExtParaRefsTo DkLaw.D.A20130010029.law extRefs_A20130010029_0 = expectedExtFaults_A20130010029_0 := by decide +kernel

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20200135029", "60 b", 0⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := [⟨"§ 1, stk. 3", "A20200135029 § 60 b", "missing_para"⟩]
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20200135429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20200135429", "2", 2⟩, ⟨"§ 1, stk. 3", "A20200135429", "2", 3⟩]
def expectedExtFaults_A20200135429_0 : List ParaFault := []
theorem ext_verified_A20200135429_0 : checkExtParaRefsTo DkLaw.D.A20200135429.law extRefs_A20200135429_0 = expectedExtFaults_A20200135429_0 := by decide +kernel

def extRefs_A20250031829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250031829", "5", 0⟩, ⟨"§ 1, stk. 3", "A20250031829", "3", 1⟩, ⟨"§ 1, stk. 3", "A20250031829", "3 d", 0⟩, ⟨"§ 1, stk. 3", "A20250031829", "3 a", 0⟩, ⟨"§ 1, stk. 3", "A20250031829", "3 g", 0⟩]
def expectedExtFaults_A20250031829_0 : List ParaFault := []
theorem ext_verified_A20250031829_0 : checkExtParaRefsTo DkLaw.D.A20250031829.law extRefs_A20250031829_0 = expectedExtFaults_A20250031829_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250101729", "12", 0⟩, ⟨"§ 1, stk. 3", "A20250101729", "13", 0⟩, ⟨"§ 1, stk. 3", "A20250101729", "35", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B20000069105
