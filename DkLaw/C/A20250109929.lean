import DkLaw.Basic
import DkLaw.D.A20190042629
import DkLaw.D.A20230001129
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029

namespace DkLaw.C.A20250109929
open DkLaw

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 8, stk. 10", "A20190042629", "36", 0⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20230001129_0 : List ExtParaRef := [⟨"§ 8, stk. 10", "A20230001129", "13 a", 0⟩]
def expectedExtFaults_A20230001129_0 : List ParaFault := []
theorem ext_verified_A20230001129_0 : checkExtParaRefsTo DkLaw.D.A20230001129.law extRefs_A20230001129_0 = expectedExtFaults_A20230001129_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240001229", "5", 0⟩, ⟨"§ 5, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 5, stk. 1", "A20240001229", "10", 2⟩, ⟨"§ 5, stk. 1", "A20240001229", "11", 0⟩, ⟨"§ 5, stk. 1", "A20240001229", "13", 0⟩, ⟨"§ 8, stk. 12", "A20240001229", "5", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 8, stk. 10", "A20240046029", "33 d", 0⟩, ⟨"§ 8, stk. 10", "A20240046029", "33 c", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.A20250109929
