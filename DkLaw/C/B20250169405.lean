import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20260080829
import DkLaw.D.A20260096929
import DkLaw.D.B20260003805

namespace DkLaw.C.B20250169405
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 2", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2", "A20260080829", "53", 12⟩, ⟨"§ 5, stk. 1", "A20260080829", "53", 12⟩, ⟨"§ 9, stk. 1", "A20260080829", "53", 12⟩, ⟨"§ 9, stk. 2", "A20260080829", "53", 12⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260096929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260096929", "1", 2⟩, ⟨"§ 1, stk. 1", "A20260096929", "1", 3⟩, ⟨"§ 1, stk. 1", "A20260096929", "2", 0⟩, ⟨"§ 4, stk. 2", "A20260096929", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20260096929", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20260096929", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20260096929", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20260096929", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20260096929", "7", 4⟩]
def expectedExtFaults_A20260096929_0 : List ParaFault := []
theorem ext_verified_A20260096929_0 : checkExtParaRefsTo DkLaw.D.A20260096929.law extRefs_A20260096929_0 = expectedExtFaults_A20260096929_0 := by decide +kernel

def extRefs_B20260003805_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20260003805", "10", 0⟩]
def expectedExtFaults_B20260003805_0 : List ParaFault := []
theorem ext_verified_B20260003805_0 : checkExtParaRefsTo DkLaw.D.B20260003805.law extRefs_B20260003805_0 = expectedExtFaults_B20260003805_0 := by decide +kernel

end DkLaw.C.B20250169405
