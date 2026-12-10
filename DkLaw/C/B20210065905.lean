import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260080829
import DkLaw.D.B20230121805

namespace DkLaw.C.B20210065905
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 3", "A20260080829", "88", 1⟩, ⟨"§ 3", "A20260080829", "88", 2⟩, ⟨"§ 17, stk. 1", "A20260080829", "90 b", 5⟩, ⟨"§ 17, stk. 2", "A20260080829", "90 b", 3⟩, ⟨"§ 17, stk. 3", "A20260080829", "90 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 5⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20230121805_0 : List ExtParaRef := [⟨"§ 22", "B20230121805", "19", 0⟩]
def expectedExtFaults_B20230121805_0 : List ParaFault := []
theorem ext_verified_B20230121805_0 : checkExtParaRefsTo DkLaw.D.B20230121805.law extRefs_B20230121805_0 = expectedExtFaults_B20230121805_0 := by decide +kernel

end DkLaw.C.B20210065905
