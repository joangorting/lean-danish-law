import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20240061330

namespace DkLaw.C.B20240089705
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20240061330_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240061330", "2", 1⟩, ⟨"§ 3", "A20240061330", "10", 1⟩, ⟨"§ 4, stk. 1", "A20240061330", "10", 1⟩, ⟨"§ 8", "A20240061330", "7", 0⟩, ⟨"§ 8", "A20240061330", "11", 1⟩, ⟨"§ 9", "A20240061330", "10", 1⟩, ⟨"§ 14, stk. 1", "A20240061330", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20240061330", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20240061330", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20240061330", "12", 0⟩]
def expectedExtFaults_A20240061330_0 : List ParaFault := []
theorem ext_verified_A20240061330_0 : checkExtParaRefsTo DkLaw.D.A20240061330.law extRefs_A20240061330_0 = expectedExtFaults_A20240061330_0 := by decide +kernel

end DkLaw.C.B20240089705
