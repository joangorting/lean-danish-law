import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.A20250154229
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529
import DkLaw.D.B20240142605

namespace DkLaw.C.B20240152905
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 37", "A20250154129", "1", 1⟩, ⟨"§ 37", "A20250154129", "20", 0⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20250154229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250154229", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250154229", "14", 2⟩]
def expectedExtFaults_A20250154229_0 : List ParaFault := []
theorem ext_verified_A20250154229_0 : checkExtParaRefsTo DkLaw.D.A20250154229.law extRefs_A20250154229_0 = expectedExtFaults_A20250154229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "5", 1⟩, ⟨"§ 1, stk. 2", "A20260043229", "5", 1⟩, ⟨"§ 12", "A20260043229", "77", 4⟩, ⟨"§ 12", "A20260043229", "77", 5⟩, ⟨"§ 13", "A20260043229", "182", 0⟩, ⟨"§ 14", "A20260043229", "78", 5⟩, ⟨"§ 22", "A20260043229", "77", 10⟩, ⟨"§ 32", "A20260043229", "124", 0⟩, ⟨"§ 32", "A20260043229", "126", 0⟩, ⟨"§ 44", "A20260043229", "7", 1⟩, ⟨"§ 44", "A20260043229", "8", 2⟩, ⟨"§ 44", "A20260043229", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "199", 12⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 32", "A20260043229 § 126", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044529", "1", 2⟩, ⟨"§ 11", "A20260044529", "51", 0⟩, ⟨"§ 11", "A20260044529", "53", 0⟩, ⟨"§ 12", "A20260044529", "60", 4⟩, ⟨"§ 12", "A20260044529", "60", 5⟩, ⟨"§ 32", "A20260044529", "9", 1⟩, ⟨"§ 42, stk. 1", "A20260044529", "73", 3⟩, ⟨"§ 42, stk. 1", "A20260044529", "74", 7⟩, ⟨"Indledning (hjemmel)", "A20260044529", "98", 10⟩, ⟨"Indledning (hjemmel)", "A20260044529", "190", 6⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_B20240142605_0 : List ExtParaRef := [⟨"§ 13", "B20240142605", "2", 0⟩, ⟨"§ 13", "B20240142605", "14", 0⟩]
def expectedExtFaults_B20240142605_0 : List ParaFault := [⟨"§ 13", "B20240142605 § 14", "missing_para"⟩]
theorem ext_verified_B20240142605_0 : checkExtParaRefsTo DkLaw.D.B20240142605.law extRefs_B20240142605_0 = expectedExtFaults_B20240142605_0 := by decide +kernel

end DkLaw.C.B20240152905
