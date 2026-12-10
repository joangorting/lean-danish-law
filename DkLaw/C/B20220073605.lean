import DkLaw.Basic
import DkLaw.D.A20200185330
import DkLaw.D.A20240028929
import DkLaw.D.A20240126829
import DkLaw.D.A20260089629
import DkLaw.D.B20200082505

namespace DkLaw.C.B20220073605
open DkLaw

def extRefs_A20200185330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200185330", "12 b", 6⟩]
def expectedExtFaults_A20200185330_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200185330 § 12 b", "missing_para"⟩]
theorem ext_verified_A20200185330_0 : checkExtParaRefsTo DkLaw.D.A20200185330.law extRefs_A20200185330_0 = expectedExtFaults_A20200185330_0 := by decide +kernel

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20240028929", "10", 0⟩, ⟨"§ 11, stk. 1", "A20240028929", "10", 1⟩, ⟨"§ 11, stk. 2", "A20240028929", "10", 1⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20240126829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240126829", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20240126829", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20240126829", "21 b", 3⟩]
def expectedExtFaults_A20240126829_0 : List ParaFault := []
theorem ext_verified_A20240126829_0 : checkExtParaRefsTo DkLaw.D.A20240126829.law extRefs_A20240126829_0 = expectedExtFaults_A20240126829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260089629", "48", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20200082505_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20200082505", "4", 4⟩, ⟨"§ 8, stk. 1", "B20200082505", "15", 3⟩]
def expectedExtFaults_B20200082505_0 : List ParaFault := []
theorem ext_verified_B20200082505_0 : checkExtParaRefsTo DkLaw.D.B20200082505.law extRefs_B20200082505_0 = expectedExtFaults_B20200082505_0 := by decide +kernel

end DkLaw.C.B20220073605
