import DkLaw.Basic
import DkLaw.D.A20090150630
import DkLaw.D.A20130160730
import DkLaw.D.A20140071930
import DkLaw.D.A20150073730
import DkLaw.D.A20190142430
import DkLaw.D.A20190155230
import DkLaw.D.A20220080230
import DkLaw.D.A20230109129
import DkLaw.D.A20230153630
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229
import DkLaw.D.A20240061730
import DkLaw.D.A20240062430
import DkLaw.D.A20240062530
import DkLaw.D.A20240105029
import DkLaw.D.A20240145530
import DkLaw.D.A20250064729
import DkLaw.D.A20250070130
import DkLaw.D.A20250162230
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260118105
open DkLaw

def extRefs_A20090150630_0 : List ExtParaRef := [⟨"§ 15", "A20090150630", "1", 0⟩, ⟨"§ 15", "A20090150630", "2", 1⟩]
def expectedExtFaults_A20090150630_0 : List ParaFault := []
theorem ext_verified_A20090150630_0 : checkExtParaRefsTo DkLaw.D.A20090150630.law extRefs_A20090150630_0 = expectedExtFaults_A20090150630_0 := by decide +kernel

def extRefs_A20130160730_0 : List ExtParaRef := [⟨"§ 16", "A20130160730", "1", 0⟩, ⟨"§ 16", "A20130160730", "1 c", 3⟩, ⟨"§ 16", "A20130160730", "3 a", 3⟩]
def expectedExtFaults_A20130160730_0 : List ParaFault := [⟨"§ 16", "A20130160730 § 1 c", "missing_para"⟩, ⟨"§ 16", "A20130160730 § 3 a", "missing_para"⟩]
theorem ext_verified_A20130160730_0 : checkExtParaRefsTo DkLaw.D.A20130160730.law extRefs_A20130160730_0 = expectedExtFaults_A20130160730_0 := by decide +kernel

def extRefs_A20140071930_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20140071930", "1", 0⟩]
def expectedExtFaults_A20140071930_0 : List ParaFault := []
theorem ext_verified_A20140071930_0 : checkExtParaRefsTo DkLaw.D.A20140071930.law extRefs_A20140071930_0 = expectedExtFaults_A20140071930_0 := by decide +kernel

def extRefs_A20150073730_0 : List ExtParaRef := [⟨"§ 17", "A20150073730", "1", 0⟩, ⟨"§ 17", "A20150073730", "15", 0⟩]
def expectedExtFaults_A20150073730_0 : List ParaFault := []
theorem ext_verified_A20150073730_0 : checkExtParaRefsTo DkLaw.D.A20150073730.law extRefs_A20150073730_0 = expectedExtFaults_A20150073730_0 := by decide +kernel

def extRefs_A20190142430_0 : List ExtParaRef := [⟨"§ 18", "A20190142430", "1", 0⟩, ⟨"§ 18", "A20190142430", "9", 3⟩]
def expectedExtFaults_A20190142430_0 : List ParaFault := []
theorem ext_verified_A20190142430_0 : checkExtParaRefsTo DkLaw.D.A20190142430.law extRefs_A20190142430_0 = expectedExtFaults_A20190142430_0 := by decide +kernel

def extRefs_A20190155230_0 : List ExtParaRef := [⟨"§ 19", "A20190155230", "1", 0⟩, ⟨"§ 19", "A20190155230", "2", 0⟩, ⟨"§ 19", "A20190155230", "8", 1⟩, ⟨"§ 19", "A20190155230", "9", 0⟩]
def expectedExtFaults_A20190155230_0 : List ParaFault := []
theorem ext_verified_A20190155230_0 : checkExtParaRefsTo DkLaw.D.A20190155230.law extRefs_A20190155230_0 = expectedExtFaults_A20190155230_0 := by decide +kernel

def extRefs_A20220080230_0 : List ExtParaRef := [⟨"§ 20", "A20220080230", "1", 0⟩, ⟨"§ 20", "A20220080230", "3", 0⟩, ⟨"§ 20", "A20220080230", "8", 3⟩]
def expectedExtFaults_A20220080230_0 : List ParaFault := []
theorem ext_verified_A20220080230_0 : checkExtParaRefsTo DkLaw.D.A20220080230.law extRefs_A20220080230_0 = expectedExtFaults_A20220080230_0 := by decide +kernel

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20230109129", "33", 0⟩, ⟨"§ 14, stk. 2", "A20230109129", "38", 0⟩, ⟨"§ 39, stk. 1", "A20230109129", "34", 0⟩, ⟨"§ 39, stk. 1", "A20230109129", "36", 0⟩, ⟨"§ 39, stk. 1", "A20230109129", "113", 1⟩, ⟨"§ 39, stk. 2", "A20230109129", "33", 0⟩, ⟨"§ 39, stk. 2", "A20230109129", "37", 0⟩, ⟨"§ 39, stk. 2", "A20230109129", "33", 2⟩, ⟨"§ 39, stk. 2", "A20230109129", "37", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "112", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20230153630_0 : List ExtParaRef := [⟨"§ 21", "A20230153630", "1", 0⟩, ⟨"§ 21", "A20230153630", "2", 0⟩, ⟨"§ 21", "A20230153630", "6", 3⟩, ⟨"§ 21", "A20230153630", "9", 3⟩]
def expectedExtFaults_A20230153630_0 : List ParaFault := []
theorem ext_verified_A20230153630_0 : checkExtParaRefsTo DkLaw.D.A20230153630.law extRefs_A20230153630_0 = expectedExtFaults_A20230153630_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240043529", "12", 2⟩, ⟨"§ 3, stk. 1", "A20240043529", "14", 0⟩, ⟨"§ 3, stk. 1", "A20240043529", "17", 2⟩, ⟨"§ 3, stk. 1", "A20240043529", "44", 8⟩, ⟨"§ 3, stk. 1", "A20240043529", "45", 0⟩, ⟨"§ 3, stk. 1", "A20240043529", "129", 1⟩, ⟨"§ 3, stk. 1", "A20240043529", "130", 0⟩, ⟨"§ 3, stk. 1", "A20240043529", "132", 0⟩, ⟨"§ 3, stk. 1", "A20240043529", "133 a", 0⟩, ⟨"§ 3, stk. 2", "A20240043529", "132", 0⟩, ⟨"§ 4", "A20240043529", "133", 1⟩, ⟨"§ 4", "A20240043529", "133", 2⟩, ⟨"§ 30", "A20240043529", "132", 0⟩, ⟨"§ 30", "A20240043529", "133 a", 0⟩, ⟨"§ 31", "A20240043529", "50", 2⟩, ⟨"§ 31", "A20240043529", "50", 5⟩, ⟨"§ 31", "A20240043529", "80", 1⟩, ⟨"§ 31", "A20240043529", "81", 1⟩, ⟨"§ 31", "A20240043529", "81 a", 1⟩, ⟨"§ 31", "A20240043529", "81 a", 2⟩, ⟨"§ 31", "A20240043529", "82", 0⟩, ⟨"§ 31", "A20240043529", "86", 1⟩, ⟨"§ 31", "A20240043529", "87", 1⟩, ⟨"§ 32, stk. 1", "A20240043529", "44", 0⟩, ⟨"§ 32, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 32, stk. 2", "A20240043529", "106", 0⟩, ⟨"§ 32, stk. 2", "A20240043529", "44", 5⟩, ⟨"§ 32, stk. 2", "A20240043529", "44", 7⟩, ⟨"§ 33, stk. 1", "A20240043529", "45", 0⟩, ⟨"§ 33, stk. 2", "A20240043529", "45", 2⟩, ⟨"§ 34", "A20240043529", "129", 1⟩, ⟨"§ 40, stk. 4", "A20240043529", "50", 2⟩, ⟨"§ 40, stk. 4", "A20240043529", "50", 5⟩, ⟨"§ 40, stk. 4", "A20240043529", "80", 1⟩, ⟨"§ 40, stk. 4", "A20240043529", "81", 1⟩, ⟨"§ 40, stk. 4", "A20240043529", "81 a", 1⟩, ⟨"§ 40, stk. 4", "A20240043529", "81 a", 2⟩, ⟨"§ 40, stk. 4", "A20240043529", "82", 0⟩, ⟨"§ 40, stk. 4", "A20240043529", "86", 1⟩, ⟨"§ 40, stk. 4", "A20240043529", "87", 1⟩, ⟨"Indledning (hjemmel)", "A20240043529", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20240043529", "130", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "131", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 12", "A20240057229", "19", 3⟩, ⟨"§ 12", "A20240057229", "27", 2⟩, ⟨"§ 12", "A20240057229", "29", 0⟩, ⟨"§ 12", "A20240057229", "58", 0⟩, ⟨"§ 12", "A20240057229", "59", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240061730_0 : List ExtParaRef := [⟨"§ 22", "A20240061730", "1", 0⟩, ⟨"§ 22", "A20240061730", "3", 0⟩, ⟨"§ 22", "A20240061730", "7", 3⟩, ⟨"§ 22", "A20240061730", "11", 3⟩, ⟨"§ 22", "A20240061730", "13", 2⟩]
def expectedExtFaults_A20240061730_0 : List ParaFault := []
theorem ext_verified_A20240061730_0 : checkExtParaRefsTo DkLaw.D.A20240061730.law extRefs_A20240061730_0 = expectedExtFaults_A20240061730_0 := by decide +kernel

def extRefs_A20240062430_0 : List ExtParaRef := [⟨"§ 23", "A20240062430", "1", 0⟩, ⟨"§ 23", "A20240062430", "2", 0⟩, ⟨"§ 23", "A20240062430", "5", 4⟩, ⟨"§ 23", "A20240062430", "8", 0⟩]
def expectedExtFaults_A20240062430_0 : List ParaFault := []
theorem ext_verified_A20240062430_0 : checkExtParaRefsTo DkLaw.D.A20240062430.law extRefs_A20240062430_0 = expectedExtFaults_A20240062430_0 := by decide +kernel

def extRefs_A20240062530_0 : List ExtParaRef := [⟨"§ 24", "A20240062530", "1", 0⟩, ⟨"§ 24", "A20240062530", "2", 0⟩, ⟨"§ 24", "A20240062530", "5", 3⟩, ⟨"§ 24", "A20240062530", "8", 3⟩]
def expectedExtFaults_A20240062530_0 : List ParaFault := []
theorem ext_verified_A20240062530_0 : checkExtParaRefsTo DkLaw.D.A20240062530.law extRefs_A20240062530_0 = expectedExtFaults_A20240062530_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240105029", "25", 2⟩, ⟨"§ 5, stk. 1", "A20240105029", "27", 3⟩, ⟨"§ 5, stk. 1", "A20240105029", "87", 0⟩, ⟨"§ 5, stk. 1", "A20240105029", "97", 0⟩, ⟨"§ 5, stk. 2", "A20240105029", "87", 0⟩, ⟨"Indledning (hjemmel)", "A20240105029", "90", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20240145530_0 : List ExtParaRef := [⟨"§ 25", "A20240145530", "1", 0⟩, ⟨"§ 25", "A20240145530", "2", 0⟩, ⟨"§ 25", "A20240145530", "5", 3⟩, ⟨"§ 25", "A20240145530", "8", 3⟩]
def expectedExtFaults_A20240145530_0 : List ParaFault := []
theorem ext_verified_A20240145530_0 : checkExtParaRefsTo DkLaw.D.A20240145530.law extRefs_A20240145530_0 = expectedExtFaults_A20240145530_0 := by decide +kernel

def extRefs_A20250064729_0 : List ExtParaRef := [⟨"§ 13", "A20250064729", "11", 1⟩, ⟨"§ 13", "A20250064729", "11", 3⟩, ⟨"§ 13", "A20250064729", "12", 0⟩, ⟨"§ 38", "A20250064729", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20250064729", "13", 0⟩]
def expectedExtFaults_A20250064729_0 : List ParaFault := []
theorem ext_verified_A20250064729_0 : checkExtParaRefsTo DkLaw.D.A20250064729.law extRefs_A20250064729_0 = expectedExtFaults_A20250064729_0 := by decide +kernel

def extRefs_A20250070130_0 : List ExtParaRef := [⟨"§ 26", "A20250070130", "1", 0⟩, ⟨"§ 26", "A20250070130", "3", 0⟩, ⟨"§ 26", "A20250070130", "6", 3⟩, ⟨"§ 26", "A20250070130", "11", 3⟩]
def expectedExtFaults_A20250070130_0 : List ParaFault := []
theorem ext_verified_A20250070130_0 : checkExtParaRefsTo DkLaw.D.A20250070130.law extRefs_A20250070130_0 = expectedExtFaults_A20250070130_0 := by decide +kernel

def extRefs_A20250162230_0 : List ExtParaRef := [⟨"§ 27", "A20250162230", "1", 0⟩, ⟨"§ 27", "A20250162230", "3", 0⟩, ⟨"§ 27", "A20250162230", "6", 3⟩, ⟨"§ 27", "A20250162230", "9", 3⟩]
def expectedExtFaults_A20250162230_0 : List ParaFault := []
theorem ext_verified_A20250162230_0 : checkExtParaRefsTo DkLaw.D.A20250162230.law extRefs_A20250162230_0 = expectedExtFaults_A20250162230_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260011829", "95", 1⟩, ⟨"§ 7, stk. 1", "A20260011829", "95", 3⟩, ⟨"§ 7, stk. 1", "A20260011829", "95", 4⟩, ⟨"§ 7, stk. 1", "A20260011829", "99", 5⟩, ⟨"§ 7, stk. 1", "A20260011829", "122 a", 1⟩, ⟨"§ 7, stk. 1", "A20260011829", "122 a", 4⟩, ⟨"§ 7, stk. 1", "A20260011829", "122 a", 5⟩, ⟨"§ 7, stk. 1", "A20260011829", "123", 7⟩, ⟨"§ 7, stk. 1", "A20260011829", "123", 9⟩, ⟨"§ 7, stk. 1", "A20260011829", "123", 10⟩, ⟨"§ 7, stk. 1", "A20260011829", "123 a", 5⟩, ⟨"§ 7, stk. 1", "A20260011829", "124", 0⟩, ⟨"§ 8", "A20260011829", "40", 0⟩, ⟨"§ 9", "A20260011829", "92 c", 1⟩, ⟨"§ 9", "A20260011829", "96", 2⟩, ⟨"§ 9", "A20260011829", "100", 2⟩, ⟨"§ 10", "A20260011829", "92 c", 4⟩, ⟨"§ 10", "A20260011829", "92 c", 5⟩, ⟨"§ 11, stk. 1", "A20260011829", "92 d", 1⟩, ⟨"§ 35", "A20260011829", "122 a", 1⟩, ⟨"§ 35", "A20260011829", "122 a", 4⟩, ⟨"§ 36", "A20260011829", "40", 0⟩, ⟨"§ 36", "A20260011829", "87", 3⟩, ⟨"§ 36", "A20260011829", "90", 2⟩, ⟨"§ 36", "A20260011829", "95", 1⟩, ⟨"§ 36", "A20260011829", "95", 3⟩, ⟨"§ 36", "A20260011829", "95", 4⟩, ⟨"§ 37", "A20260011829", "92 c", 2⟩, ⟨"§ 37", "A20260011829", "99", 5⟩, ⟨"§ 37", "A20260011829", "123", 9⟩, ⟨"§ 37", "A20260011829", "134 a", 1⟩, ⟨"§ 37", "A20260011829", "134 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260118105
