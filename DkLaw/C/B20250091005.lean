import DkLaw.Basic
import DkLaw.D.A20190077929
import DkLaw.D.A20190078629
import DkLaw.D.A20230039529
import DkLaw.D.A20240039629
import DkLaw.D.A20240069129
import DkLaw.D.A20260038329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20250091005
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190077929", "35", 1⟩, ⟨"§ 20", "A20190077929", "14", 7⟩, ⟨"§ 20", "A20190077929", "37", 2⟩, ⟨"Indledning (hjemmel)", "A20190077929", "14", 7⟩, ⟨"Indledning (hjemmel)", "A20190077929", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20190077929", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20190077929", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20190077929", "44", 1⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20190078629_0 : List ExtParaRef := [⟨"§ 20", "A20190078629", "14", 7⟩, ⟨"§ 20", "A20190078629", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20190078629", "11", 5⟩, ⟨"Indledning (hjemmel)", "A20190078629", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20190078629", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20190078629", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20190078629", "39", 1⟩]
def expectedExtFaults_A20190078629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190078629 § 11, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20190078629_0 : checkExtParaRefsTo DkLaw.D.A20190078629.law extRefs_A20190078629_0 = expectedExtFaults_A20190078629_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20230039529", "19", 1⟩, ⟨"§ 12, stk. 3", "A20230039529", "19", 3⟩, ⟨"§ 12, stk. 3", "A20230039529", "17", 3⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240039629", "7 a", 0⟩, ⟨"§ 7, stk. 1", "A20240039629", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "32", 3⟩, ⟨"Indledning (hjemmel)", "A20240039629", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20240039629", "14", 7⟩, ⟨"Indledning (hjemmel)", "A20240039629", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "37", 2⟩, ⟨"Indledning (hjemmel)", "A20240039629", "45", 1⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240039629 § 14", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20240039629 § 45", "missing_para"⟩]
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240069129", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240069129", "7", 7⟩, ⟨"Indledning (hjemmel)", "A20240069129", "7", 8⟩, ⟨"Indledning (hjemmel)", "A20240069129", "7", 9⟩, ⟨"Indledning (hjemmel)", "A20240069129", "7 a", 2⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260038329", "6", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 6⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 5, stk. 1", "A20260095329", "8", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "8", 2⟩, ⟨"§ 5, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 m", 0⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 a", 0⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 i", 5⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 i", 6⟩, ⟨"§ 5, stk. 5", "A20260095329", "9 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20250091005
