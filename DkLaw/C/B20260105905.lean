import DkLaw.Basic
import DkLaw.D.A20240028929
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260096529

namespace DkLaw.C.B20260105905
open DkLaw

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240028929", "7", 4⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 9, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 9, stk. 3", "A20250129429", "152 c", 0⟩, ⟨"§ 9, stk. 3", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "109", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260096529_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260096529", "2", 0⟩, ⟨"§ 8, stk. 1", "A20260096529", "2", 1⟩, ⟨"§ 8, stk. 1", "A20260096529", "2", 2⟩, ⟨"§ 8, stk. 2", "A20260096529", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20260096529", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20260096529", "4", 6⟩, ⟨"Indledning (hjemmel)", "A20260096529", "4", 7⟩, ⟨"Indledning (hjemmel)", "A20260096529", "6", 6⟩, ⟨"Indledning (hjemmel)", "A20260096529", "6 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260096529", "6 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260096529", "9", 4⟩]
def expectedExtFaults_A20260096529_0 : List ParaFault := []
theorem ext_verified_A20260096529_0 : checkExtParaRefsTo DkLaw.D.A20260096529.law extRefs_A20260096529_0 = expectedExtFaults_A20260096529_0 := by decide +kernel

end DkLaw.C.B20260105905
