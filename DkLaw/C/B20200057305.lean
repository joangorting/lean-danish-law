import DkLaw.Basic
import DkLaw.D.A20200057230
import DkLaw.D.A20240001229
import DkLaw.D.A20250122229
import DkLaw.D.A20250150029

namespace DkLaw.C.B20200057305
open DkLaw

def extRefs_A20200057230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200057230", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20200057230", "7", 6⟩, ⟨"Indledning (hjemmel)", "A20200057230", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20200057230", "9", 2⟩]
def expectedExtFaults_A20200057230_0 : List ParaFault := []
theorem ext_verified_A20200057230_0 : checkExtParaRefsTo DkLaw.D.A20200057230.law extRefs_A20200057230_0 = expectedExtFaults_A20200057230_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 6", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 6", "A20250122229", "6", 1⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 6", "A20250150029", "8 x", 0⟩, ⟨"§ 6", "A20250150029", "8 b", 1⟩, ⟨"§ 6", "A20250150029", "8 x", 1⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20200057305
