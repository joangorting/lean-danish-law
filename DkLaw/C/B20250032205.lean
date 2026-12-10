import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260065829
import DkLaw.D.A20260087029
import DkLaw.D.B20190047905
import DkLaw.D.B20250167105

namespace DkLaw.C.B20250032205
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260038129", "66", 2⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260065829", "46", 0⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "9 a", 0⟩, ⟨"§ 1, stk. 2", "A20260087029", "1", 0⟩, ⟨"§ 1, stk. 2", "A20260087029", "9 a", 3⟩, ⟨"§ 5, stk. 1", "A20260087029", "54", 0⟩, ⟨"§ 10, stk. 1", "A20260087029", "9 a", 4⟩, ⟨"§ 11, stk. 1", "A20260087029", "9 a", 6⟩, ⟨"§ 11, stk. 2", "A20260087029", "2", 1⟩, ⟨"§ 11, stk. 2", "A20260087029", "19", 1⟩, ⟨"§ 18, stk. 1", "A20260087029", "9 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260087029", "9 a", 7⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_B20190047905_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "B20190047905", "12", 0⟩, ⟨"§ 14, stk. 1", "B20190047905", "14", 0⟩]
def expectedExtFaults_B20190047905_0 : List ParaFault := []
theorem ext_verified_B20190047905_0 : checkExtParaRefsTo DkLaw.D.B20190047905.law extRefs_B20190047905_0 = expectedExtFaults_B20190047905_0 := by decide +kernel

def extRefs_B20250167105_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "B20250167105", "55", 0⟩]
def expectedExtFaults_B20250167105_0 : List ParaFault := []
theorem ext_verified_B20250167105_0 : checkExtParaRefsTo DkLaw.D.B20250167105.law extRefs_B20250167105_0 = expectedExtFaults_B20250167105_0 := by decide +kernel

end DkLaw.C.B20250032205
