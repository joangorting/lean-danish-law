import DkLaw.Basic
import DkLaw.D.A19860060829
import DkLaw.D.A20130060330
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20240111005

namespace DkLaw.C.B20260027505
open DkLaw

def extRefs_A19860060829_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A19860060829", "17", 0⟩]
def expectedExtFaults_A19860060829_0 : List ParaFault := []
theorem ext_verified_A19860060829_0 : checkExtParaRefsTo DkLaw.D.A19860060829.law extRefs_A19860060829_0 = expectedExtFaults_A19860060829_0 := by decide +kernel

def extRefs_A20130060330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130060330", "5", 2⟩]
def expectedExtFaults_A20130060330_0 : List ParaFault := []
theorem ext_verified_A20130060330_0 : checkExtParaRefsTo DkLaw.D.A20130060330.law extRefs_A20130060330_0 = expectedExtFaults_A20130060330_0 := by decide +kernel

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "90", 3⟩, ⟨"Indledning (hjemmel)", "A20230071930", "92", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "93", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "1024", 2⟩, ⟨"Indledning (hjemmel)", "A20250045729", "1039", 4⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250129429", "70", 0⟩, ⟨"§ 3, stk. 3", "A20250129429", "245", 0⟩, ⟨"§ 3, stk. 3", "A20250129429", "81 a", 0⟩, ⟨"§ 3, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 3, stk. 3", "A20250129429", "74 a", 0⟩, ⟨"§ 5, stk. 9", "A20250129429", "58", 0⟩, ⟨"§ 5, stk. 9", "A20250129429", "68", 0⟩, ⟨"§ 5, stk. 9", "A20250129429", "74 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "997", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "1013", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260098229", "90", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "93", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20240111005_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "B20240111005", "39", 0⟩]
def expectedExtFaults_B20240111005_0 : List ParaFault := []
theorem ext_verified_B20240111005_0 : checkExtParaRefsTo DkLaw.D.B20240111005.law extRefs_B20240111005_0 = expectedExtFaults_B20240111005_0 := by decide +kernel

end DkLaw.C.B20260027505
