import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20260020629
import DkLaw.D.A20260064229
import DkLaw.D.A20260080829
import DkLaw.D.B20160098705
import DkLaw.D.B20260003905
import DkLaw.D.B20260054905

namespace DkLaw.C.B20260052505
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20240165130", "24", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20260020629", "26", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "74 a", 0⟩, ⟨"§ 1, stk. 1", "A20260080829", "75", 0⟩, ⟨"§ 1, stk. 1", "A20260080829", "74 c", 0⟩, ⟨"§ 2, stk. 3", "A20260080829", "61", 3⟩, ⟨"§ 2, stk. 4", "A20260080829", "74 a", 6⟩, ⟨"§ 2, stk. 4", "A20260080829", "74", 0⟩, ⟨"§ 4, stk. 2", "A20260080829", "58", 0⟩, ⟨"§ 4, stk. 2", "A20260080829", "60", 0⟩, ⟨"§ 4, stk. 2", "A20260080829", "73", 0⟩, ⟨"§ 5, stk. 1", "A20260080829", "74 l", 0⟩, ⟨"§ 5, stk. 2", "A20260080829", "74 b", 3⟩, ⟨"§ 5, stk. 3", "A20260080829", "48", 3⟩, ⟨"§ 5, stk. 3", "A20260080829", "53", 2⟩, ⟨"§ 5, stk. 3", "A20260080829", "53", 8⟩, ⟨"§ 6", "A20260080829", "74 a", 6⟩, ⟨"§ 6", "A20260080829", "74 l", 3⟩, ⟨"§ 6", "A20260080829", "74 l", 4⟩, ⟨"§ 6", "A20260080829", "74 l", 5⟩, ⟨"§ 6", "A20260080829", "74 l", 6⟩, ⟨"§ 8, stk. 1", "A20260080829", "74 l", 4⟩, ⟨"§ 10, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 10, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 26", "A20260080829", "77", 2⟩, ⟨"§ 26", "A20260080829", "74 o", 3⟩, ⟨"§ 28, stk. 3", "A20260080829", "86", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 i", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 l", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 n", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 n", 17⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 n", 18⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 n", 19⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 o", 6⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260080829 § 74 l, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20160098705_0 : List ExtParaRef := [⟨"§ 28, stk. 2", "B20160098705", "6", 0⟩]
def expectedExtFaults_B20160098705_0 : List ParaFault := []
theorem ext_verified_B20160098705_0 : checkExtParaRefsTo DkLaw.D.B20160098705.law extRefs_B20160098705_0 = expectedExtFaults_B20160098705_0 := by decide +kernel

def extRefs_B20260003905_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "B20260003905", "28", 0⟩]
def expectedExtFaults_B20260003905_0 : List ParaFault := []
theorem ext_verified_B20260003905_0 : checkExtParaRefsTo DkLaw.D.B20260003905.law extRefs_B20260003905_0 = expectedExtFaults_B20260003905_0 := by decide +kernel

def extRefs_B20260054905_0 : List ExtParaRef := [⟨"§ 14, stk. 6", "B20260054905", "7", 0⟩]
def expectedExtFaults_B20260054905_0 : List ParaFault := []
theorem ext_verified_B20260054905_0 : checkExtParaRefsTo DkLaw.D.B20260054905.law extRefs_B20260054905_0 = expectedExtFaults_B20260054905_0 := by decide +kernel

end DkLaw.C.B20260052505
