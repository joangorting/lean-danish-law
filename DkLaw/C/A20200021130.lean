import DkLaw.Basic
import DkLaw.D.A20240020929
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029

namespace DkLaw.C.A20200021130
open DkLaw

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 5", "A20240020929", "57", 2⟩, ⟨"§ 7", "A20240020929", "57", 3⟩, ⟨"§ 8", "A20240020929", "57", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3", "A20240046029", "56", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104029", "2", 5⟩, ⟨"§ 2", "A20240104029", "2", 6⟩, ⟨"§ 6", "A20240104029", "12", 1⟩, ⟨"§ 6", "A20240104029", "12", 4⟩, ⟨"§ 9", "A20240104029", "16 c", 5⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

end DkLaw.C.A20200021130
